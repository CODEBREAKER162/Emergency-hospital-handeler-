function showPage(page){

const pages = document.querySelectorAll(".page")

pages.forEach(p => p.style.display="none")

document.getElementById(page).style.display="block"

}

showPage("admin")



/* Admin Data */

const doctors = [
{id:1,name:"Dr Ravi",spec:"Cardiologist"},
{id:2,name:"Dr Meena",spec:"Dermatologist"}
]

const patients = 45
const appointments = 12
const revenue = 52000

document.getElementById("doctorCount").innerText = doctors.length
document.getElementById("patientCount").innerText = patients
document.getElementById("appointmentCount").innerText = appointments
document.getElementById("revenue").innerText = "₹" + revenue


const doctorTable = document.getElementById("doctorTable")

doctors.forEach(d => {

doctorTable.innerHTML += `
<tr>
<td>${d.id}</td>
<td>${d.name}</td>
<td>${d.spec}</td>
</tr>
`

})



/* Doctor Portal */

const appointmentList = [

{patient:"Rahul",time:"10:00 AM",status:"Waiting"},
{patient:"Anita",time:"11:30 AM",status:"Completed"}

]

const appointmentTable = document.getElementById("appointmentTable")

appointmentList.forEach(a => {

appointmentTable.innerHTML += `
<tr>
<td>${a.patient}</td>
<td>${a.time}</td>
<td>${a.status}</td>
</tr>
`

})



/* Patient Portal */

const form = document.getElementById("appointmentForm")

form.addEventListener("submit", function(e){

e.preventDefault()

alert("Appointment Booked Successfully!")

})



/* Pharmacy */

const medicines = [

{name:"Paracetamol",stock:200,expiry:"2027"},
{name:"Amoxicillin",stock:100,expiry:"2026"}

]

const medicineTable = document.getElementById("medicineTable")

medicines.forEach(m => {

medicineTable.innerHTML += `
<tr>
<td>${m.name}</td>
<td>${m.stock}</td>
<td>${m.expiry}</td>
</tr>
`

})