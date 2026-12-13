<!DOCTYPE html>
<html>
<head>
    <title>Shiv Shakti Tent House Bill</title>
    <link rel="stylesheet" href="bill.css">
    <script src="https://html2canvas.hertzen.com/dist/html2canvas.min.js"></script>
</head>

<body>
     


    <div id="mymenu">
        <ul>
                   <li>Home</li>
                   <li><a href="allbillphoto.jsp">Bills</a></li>
                   
                   <li><a href="bill.jsp">New Bill</a></li>                   
                   <li><a href="payment.jsp">Payment</a></li>
                   <li><a href="insertdemo.jsp">Insert</a></li>
                   <li><a href="searchdemo1.jsp">searchvillage</a></li>
                   <li><a href="searchdemo2.jsp">searchname</a></li>

                   <li><a href="showall.jsp">showall</a></li>
                   <li><a href="updatedemo.jsp">update</a></li>
                   <li><a href="deletedemo.jsp">Delete</a></li>
                   <li><a href="logout.jsp">Logout</a></li>
                   <li>About</li>
                   <li>contact</li>
              
        </ul>
    </div>
    <form action="bill2.jsp" id="billForm" method="post">
      <input type="hidden" name="billImage" id="billImage">

<div id="mydata">

<table class="bill">

    <tr>
        <td colspan="6" class="ganesh">JAY SHREE RAM</td>
    </tr>

    <tr>
        <td colspan="6">
            <h1>SHIV SHAKTI TENT HOUSE</h1>
            <h2>CHHIDGAON MEL</h2>
            <div class="district">Dist. Harda (M.P.)</div>
        </td>
    </tr>

    <!-- OWNER LEFT AND BILL NUMBER RIGHT -->

    <tr>
        <td colspan="2" class="owner">
            <h4>Owner:Komal Chouhan<br>
            Contact: 6262448628<br>
            Gmail: komalchouhan@gmail.com<br>
            Insta: komal_chouhan9</h4>
        </td>

        <td colspan="4" class="billnumber">
            <b><h1>Bill No.</h1></b>
           <input type="number" id="billno"
       value="1" min="1"
       onchange="changeBillNumber()">

<input type="hidden" name="billno" id="billnoInput"></td>
    </tr>

    <tr>
        <td colspan="2">Date</td>
        <td colspan="4">
            <input type="date" name="date" id="date">
        </td>
    </tr>

    <tr>
        <td colspan="2">Customer Name</td>
        <td colspan="4">
            <input type="text" name="name"
                   placeholder="Enter Customer Name" required>
        </td>
    </tr>

    <tr>
        <td colspan="2">Customer Address</td>
        <td colspan="4">
            <input type="text" name="add"
                   placeholder="Enter Customer Address">
        </td>
    </tr>

    <tr>
        <td colspan="2">Mobile Number</td>
        <td colspan="4">
            <input type="tel" name="mobile"
                   placeholder="Enter Mobile Number">
        </td>
    </tr>

    <tr>
        <td colspan="6" class="section">ITEM DETAILS</td>
    </tr>

    <tr class="column">
        <th>S.No.</th>
        <th>Item Name</th>
        <th>Quantity</th>
        <th>Rate</th>
        <th>Amount</th>
        <th>Action</th>
    </tr>

    <tbody id="items"></tbody>

    <tr>
        <td colspan="6">
            <button type="button" onclick="addItem()">
                + Add More Item
            </button>
        </td>
    </tr>

    <tr>
        <td colspan="4" class="right">Total Amount</td>
        <td colspan="2">
            <input type="number" id="total"
                   name="total" value="0" readonly>
        </td>
    </tr>

    <tr>
        <td colspan="4" class="right">Paid Amount</td>
        <td colspan="2">
            <input type="number" name="paid"
                   id="paid" value="0"
                   min="0" oninput="calculate()">
        </td>
    </tr>

    <tr>
        <td colspan="4" class="right">Remaining Amount</td>
        <td colspan="2">
            <input type="number" id="remaining" 
                   name="remaining" value="0" readonly>
        </td>
    </tr>

    <tr>
        <td colspan="6" class="thanks">
            THANK YOU! VISIT AGAIN
        </td>
    </tr>

</table>

<center>
    <button type="submit" class="B" data-html2canvas-ignore="true">
    New Bill
</button>
    
    
</center>

</div>

</form>

<script>

// BILL NUMBER

let billNumber = Number(localStorage.getItem("currentBill")) || 1;

function showBillNumber() {

    document.getElementById("billno").value = billNumber;

    document.getElementById("billnoInput").value = billNumber;
}

function changeBillNumber() {

    billNumber = Number(document.getElementById("billno").value);

    document.getElementById("billnoInput").value = billNumber;

    localStorage.setItem("currentBill", billNumber);
}

showBillNumber();

// CURRENT DATE

let today = new Date();

let localDate = today.getFullYear() + "-" +
    String(today.getMonth() + 1).padStart(2, '0') + "-" +
    String(today.getDate()).padStart(2, '0');

document.getElementById("date").value = localDate;


// ADD ITEM

let count = 0;

function addItem() {
    let tbody = document.getElementById("items");
    let row = document.createElement("tr");

    row.innerHTML = `
        <td class="serial"></td>
        <td><input type="text" name="itemName[]" placeholder="Item Name"></td>
        <td><input type="number" name="qty[]" min="0" class="qty" oninput="calculate()"></td>
        <td><input type="number" name="rate[]" min="0" class="rate" oninput="calculate()"></td>
        <td class="amount">0.00</td>
        <td><button type="button" class="remove" onclick="removeItem(this)">Remove</button></td>
    `;

    tbody.appendChild(row);
    updateSerial();
    calculate();
}

function updateSerial() {
    let rows = document.querySelectorAll("#items tr");

    rows.forEach((row, index) => {
        row.querySelector(".serial").innerText = index + 1;
    });
}

// REMOVE ITEM

function removeItem(button) {

    button.closest("tr").remove();

    updateSerial();

    calculate();
}


// UPDATE SERIAL NUMBER

function updateSerial() {

    let rows = document.querySelectorAll("#items tr");

    count = 0;

    rows.forEach(row => {

        count++;

        row.cells[0].innerText = count;

    });
}


// CALCULATION

function calculate() {

    let rows = document.querySelectorAll("#items tr");

    let total = 0;

    rows.forEach(row => {

        let qty = Number(row.querySelector(".qty").value) || 0;

        let rate = Number(row.querySelector(".rate").value) || 0;

        let amount = qty * rate;

        row.querySelector(".amount").innerText =
            amount.toFixed(2);

        total += amount;

    });

    let paid = Number(document.getElementById("paid").value) || 0;

    document.getElementById("total").value =
        total.toFixed(2);

    document.getElementById("remaining").value =
        (total - paid).toFixed(2);

}


// SAVE BILL AND MOVE TO NEXT BILL NUMBER

document.getElementById("billForm").addEventListener("submit", async function(e) {

    e.preventDefault();

    try {
        let canvas = await html2canvas(document.getElementById("mydata"));

        document.getElementById("billImage").value =
            canvas.toDataURL("image/png");

        localStorage.setItem("currentBill", billNumber + 1);

        this.submit();

    } catch(error) {
        alert("Bill image create nahi hui!");
        console.log(error);
    }

});


// INITIAL ITEMS

addItem();
addItem();
addItem();

</script>

</body>
</html>