import React from 'react'
import Navbar from '@/Components/Navbar';

function Home(props) {
  const {pithas, students, title,msg} =props;
  return (
    <>
    <Navbar />

   <h3>Home</h3>
   {console.log(props)}
   <div className="">{title}</div>
   <div className="">{msg}</div>
   
    <ul>
    {props.pithas?.map((x) =>{
     return<li> {x} </li>
    })}
    </ul>

    <table border="1" cellPadding="2" cellSpacing="0">
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Address</th>
      </tr>

      {props.students?.map((student) => (
        <tr key={student.id}>
          <td>{student.id}</td>
          <td>{student.name}</td>
          <td>{student.email}</td>
          <td>{student.address}</td>
        </tr>
      ))}
    </table>
    </>
  );
}

export default Home