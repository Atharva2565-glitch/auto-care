<%@ Page Title="" Language="C#" MasterPageFile="~/admin/admin.master" AutoEventWireup="true" CodeFile="home.aspx.cs" Inherits="admin_home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .dashboard-card{
            border-radius:20px;
            text-align:center;
            background:#fff;
            padding:30px 20px;
            width:100%;
            box-shadow:0 4px 15px rgba(0,0,0,0.08);
            position:relative;
            overflow:hidden;
            border-top:4px solid transparent;
            height:100%;
        }

        .dashboard-card:hover{
            transform:translate(+7px);
            box-shadow:0 10px 25px rgba(0,123,255,0.3);
            border-top-color:#007bff;
        }

        .dashboard-card svg{
            width:45px;
            height:45px;
            margin-bottom:10px;
        }

        .dashboard-card svg:hover{
            transform:scale(1.2);
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container my-5">
        <div class="row g-4">
            <div class="col-xl-3 col-4 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-people-fill" viewBox="0 0 16 16">
                    <path d="M7 14s-1 0-1-1 1-4 5-4 5 3 5 4-1 1-1 1zm4-6a3 3 0 1 0 0-6 3 3 0 0 0 0 6m-5.784 6A2.24 2.24 0 0 1 5 13c0-1.355.68-2.75 1.936-3.72A6.3 6.3 0 0 0 5 9c-4 0-5 3-5 4s1 1 1 1zM4.5 8a2.5 2.5 0 1 0 0-5 2.5 2.5 0 0 0 0 5"/>
                    </svg>
                    <h5>User</h5>
                    <asp:label runat="server" ID="lblusers"></asp:label>
                </div>
            </div>
            <div class="col-xl-3 col-4 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-buildings" viewBox="0 0 16 16">
  <path d="M14.763.075A.5.5 0 0 1 15 .5v15a.5.5 0 0 1-.5.5h-3a.5.5 0 0 1-.5-.5V14h-1v1.5a.5.5 0 0 1-.5.5h-9a.5.5 0 0 1-.5-.5V10a.5.5 0 0 1 .342-.474L6 7.64V4.5a.5.5 0 0 1 .276-.447l8-4a.5.5 0 0 1 .487.022M6 8.694 1 10.36V15h5zM7 15h2v-1.5a.5.5 0 0 1 .5-.5h2a.5.5 0 0 1 .5.5V15h2V1.309l-7 3.5z"/>
  <path d="M2 11h1v1H2zm2 0h1v1H4zm-2 2h1v1H2zm2 0h1v1H4zm4-4h1v1H8zm2 0h1v1h-1zm-2 2h1v1H8zm2 0h1v1h-1zm2-2h1v1h-1zm0 2h1v1h-1zM8 7h1v1H8zm2 0h1v1h-1zm2 0h1v1h-1zM8 5h1v1H8zm2 0h1v1h-1zm2 0h1v1h-1zm0-2h1v1h-1z"/>
</svg>
                    <h5>Service centers</h5>
                    <asp:label runat="server" ID="lblsercen"></asp:label>
                </div>
            </div>
            <div class="col-xl-3 col-4 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>
                        <asp:Image ID="Image2" runat="server" ImageUrl="~/images/services icon.png" />
                    </h5>
                    <h5>Services</h5>
                    <asp:label runat="server" ID="lblservices" img src="../images/services%20icon.png" ></asp:label>
                </div>
            </div>
            <div class="col-xl-3 col-4 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-star-fill" viewBox="0 0 16 16">
  <path d="M3.612 15.443c-.386.198-.824-.149-.746-.592l.83-4.73L.173 6.765c-.329-.314-.158-.888.283-.95l4.898-.696L7.538.792c.197-.39.73-.39.927 0l2.184 4.327 4.898.696c.441.062.612.636.282.95l-3.522 3.356.83 4.73c.078.443-.36.79-.746.592L8 13.187l-4.389 2.256z"/>
</svg>
                    <h5>Feedback</h5>
                    <asp:label runat="server" text="Label" ID="lblfeedback"></asp:label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

