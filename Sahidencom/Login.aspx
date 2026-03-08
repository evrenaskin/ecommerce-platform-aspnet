<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="Sahidencom.Login" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <form id="form1" runat="server" class="d-flex justify-content-center align-items-center vh-100 bg-light">
            <div class="card shadow p-4" style="width: 400px; border-radius: 10px;">
                <h2 class="text-center mb-4 fw-bold">Login</h2>
                <!-- Email Input -->
                <div class="mb-3">
                    <label for="tboxMail" class="form-label">Email Address</label>
                    <asp:TextBox ID="tboxMail" runat="server" CssClass="form-control" TextMode="Email"
                        ToolTip="Enter your email" Placeholder="Enter your email address" />
                </div>
                <!-- Password Input -->
                <div class="mb-4">
                    <label for="tboxPassword" class="form-label">Password</label>
                    <asp:TextBox ID="tboxPassword" runat="server" CssClass="form-control" TextMode="Password"
                        ToolTip="Enter your password" Placeholder="Enter your password" />
                </div>
                <!-- Login Button -->
                <div class="text-center">
                    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary w-100"
                        OnClick="btnLogin_Click" />
                </div>
            </div>
        </form>
    </asp:Content>