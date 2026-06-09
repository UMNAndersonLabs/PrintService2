costDisplay = document.getElementById("costDisplay");
finalCostDisplay = document.getElementById("final-cost-displayer");
materialSelector = document.getElementById("order_material_id");
turboFileField = document.getElementById("turbo-file-field");
dropZone = document.getElementById("dropZone");
submitButton = document.getElementById("RealSubmit");
submitLabel = document.getElementById("submit");
paymentInfo = document.getElementById("order_payment");
materialSelector.addEventListener('change', updatePrice);
materialSelector.addEventListener('change', updateColors);
paymentInfo.addEventListener('change', validatePayment);
const EFS_REGEX = /^\d{4}-\d{5}-((\w{5}-\d{8}-\d)|(([\d\w]){5}))-\d{6}(-\d{7})?(-([\d\w]){10})?(-\d{10})?(-\w{2})?$/
const PCS_REGEX = /^\d{5}(\d?){4}$/

document.addEventListener("turbo:frame-load", function (e) {
    updateCostEstimates();
    submitEnabled();
})

function regexOnPaymentInfo() {
    const userInput = paymentInfo.value.replace(/\s/g, '');
    const valid = EFS_REGEX.test(userInput) || PCS_REGEX.test(userInput);
    return valid;
}

function validatePayment() {
    if (regexOnPaymentInfo() === false) {
        alert("Invalid payment string")
    }
    submitEnabled();
}

//consume default file drop functionality
window.addEventListener("drop", (e) => {
    if ([...e.dataTransfer.items].some((item) => item.kind === "file")) {
        e.preventDefault();
    }
});

function submitEnabled() {
    if (regexOnPaymentInfo() && document.querySelectorAll(".list-element").length > 0) {
        submitLabel.classList = "gradient-button";
        submitLabel.htmlFor = "RealSubmit";
        submitButton.disabled = false;

    } else {
        submitLabel.classList = "gradient-button-disabled";
        submitLabel.htmlFor = "";
        submitButton.disabled = true;
    }
}

function returnFileSize(number) {
    if (number < 1e3) {
        return `${number} bytes`;
    } else if (number >= 1e3 && number < 1e6) {
        return `${(number / 1e3).toFixed(1)} KB`;
    }
    return `${(number / 1e6).toFixed(1)} MB`;
}

function updatePrice(e) {
    const price = prices[materialSelector.selectedIndex];
    costDisplay.innerHTML = " cost is " + price + "$ per gram";
}

function updateColors(e) {
    dummyOption = document.getElementById("colorTemplate");
    dropdownColor = document.getElementById("colorSelect");
    dropdownColor.innerHTML = "";//clear all children
    newOptions = colors[materialSelector.selectedIndex].split(",");
    dropdownColor.appendChild(dummyOption.cloneNode(true));//add the default
    for (var i = 0; i < newOptions.length; i++) {
        colorOption = dummyOption.cloneNode(false);//we shouldn't need deep clone
        colorOption.classList = "";
        colorOption.value = newOptions[i];
        colorOption.innerHTML = newOptions[i];
        dropdownColor.appendChild(colorOption);
    }
    updateCostEstimates();
}

function updateCostEstimates() {
    const currentPrinterID = materials_printers[materialSelector.selectedIndex] - 1;
    const price = prices[materialSelector.selectedIndex];
    let costTotal = 0;
    //use current printer to get correct volume from each model.
    const individualCostDisplays = document.getElementsByClassName("file-display-list-element");
    for (let i = 0; i < individualCostDisplays.length; i++) {
        row = individualCostDisplays[i];
        const volumes = JSON.parse(row.getElementsByClassName("individual-cost-volume")[0].innerHTML);
        //{"id":30,"bambulabs":0.3681655824184418,"stratasys_support":null,"stratasys_model":null,"resin":null}
        const currentPrinterName = name_mapping[printers_names[currentPrinterID]];
        const currentVolume = volumes[currentPrinterName]
        let finalCost = currentVolume * price;
        console.log(printers_names[currentPrinterID])
        let thisCostDisplay = row.getElementsByClassName("individual-cost-display")[0];
        if (currentVolume != null && currentVolume >= 0) {
            thisCostDisplay.innerHTML = finalCost.toFixed(2) + "$";
            costTotal += finalCost;
        } else {
            //we hit an error code. Sadge.
            switch (currentVolume) {
                case -101:
                    thisCostDisplay.innerHTML = "Slice Error";
                    break;
                case null:
                    thisCostDisplay.innerHTML = "Reload Page Soon";
                    break;
                default:
                    thisCostDisplay.innerHTML = "Error " + currentVolume;
            }
        }
    }
    finalCostDisplay.innerHTML = costTotal.toFixed(2) + "$";
}

updatePrice();
updateColors();
submitEnabled();