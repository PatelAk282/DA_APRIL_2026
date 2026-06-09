function showName()
{
    
    let fullname = document.getElementById("txtName").value;

    
    console.log("Full Name :", fullname);

    
    let arr = fullname.split(" ");

    
    let firstName = arr[0];
    let lastName = arr[1];

    
    console.log("First Name :", firstName);
    console.log("Last Name :", lastName);

    
    document.getElementById("demo").innerHTML =
        "First Name : " + firstName + "<br>" +
        "Last Name : " + lastName;
}