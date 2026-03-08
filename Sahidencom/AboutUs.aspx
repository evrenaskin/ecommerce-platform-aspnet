<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="Sahidencom.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8 text-center">
                <h1 class="mb-4 fw-bold">About Us</h1>
                <p class="lead text-muted">
                    <asp:Label ID="Label1" runat="server" Text="&quot;We set out in 2024 to become Turkey's sahiden.com....&quot;"></asp:Label>
                </p>
                <hr class="my-4">
                <p class="text-muted">
                    <asp:Label ID="Label2" runat="server" Text="The first address for classifieds and shopping in Turkey, sahiden.com, was launched in 2024 by Evren Askin. Beyond being an e-commerce site, sahiden.com, which is also the representative of the process from the birth of e-commerce in our country to the present, has the distinction of being one of the largest e-commerce and classifieds platforms in Turkey."></asp:Label>
                </p>
            </div>
        </div>
    </div>
</asp:Content>
