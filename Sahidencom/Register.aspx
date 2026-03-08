<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs"
    Inherits="Sahidencom.Register" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container mt-5">
            <div class="card p-4 shadow-lg">
                <h2 class="text-center mb-4 fw-bold">Register</h2>
                <form id="form1" runat="server">
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="tboxFirstName" class="form-label">First Name</label>
                            <asp:TextBox ID="tboxFirstName" runat="server" class="form-control"
                                placeholder="Enter your first name" ToolTip="Enter your first name"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label for="tboxLastName" class="form-label">Last Name</label>
                            <asp:TextBox ID="tboxLastName" runat="server" class="form-control"
                                placeholder="Enter your last name" ToolTip="Enter your last name"></asp:TextBox>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="tboxMail" class="form-label">Email Address</label>
                        <asp:TextBox ID="tboxMail" runat="server" class="form-control" TextMode="Email"
                            placeholder="Enter your email" ToolTip="Enter your email"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="tboxPassword" class="form-label">Password</label>
                        <asp:TextBox ID="tboxPassword" runat="server" class="form-control" TextMode="Password"
                            placeholder="Enter your password" ToolTip="Enter your password"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="tboxPhone" class="form-label">Phone Number</label>
                        <asp:TextBox ID="tboxPhone" runat="server" class="form-control" TextMode="Phone"
                            placeholder="Enter your phone number" ToolTip="Enter your phone number"></asp:TextBox>
                    </div>

                    <div class="text-center">
                        <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click"
                            CssClass="btn btn-primary" />
                    </div>
                    <div class="text-center mt-3">
                        <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="false" CssClass="fw-bold">
                        </asp:Label>
                    </div>
                </form>
            </div>
        </div>
    </asp:Content>