<%@ Page Title="" Language="C#" MasterPageFile="~/AdminLayout.Master" EnableEventValidation="false"
    AutoEventWireup="true" CodeBehind="Messages.aspx.cs" Inherits="Sahidencom.Messages" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container mt-5">
            <h2 class="text-center mb-4">Messages</h2>
            <form id="form1" runat="server">
                <asp:DataList ID="DataList1" runat="server" class="list-group" BorderColor="Black" RepeatLayout="Flow">
                    <ItemTemplate>
                        <!-- Box content with white background -->
                        <div class="list-group-item mb-3 rounded-3 shadow"
                            style="border: 1px solid #ddd; background-color: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);">
                            <p class="text-dark mb-3" style="font-weight: bold; display: inline-block;">Sender Name:
                            </p>
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("ContactName") %>'
                                Style="font-weight: normal; display: inline-block;"></asp:Label>
                            <p></p>
                            <p class="text-dark mb-3" style="font-weight: bold; display: inline-block;">Sender Email
                                Address: </p>
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("ContactMail") %>'
                                Style="font-weight: normal; display: inline-block;"></asp:Label>
                            <p></p>
                            <p class="text-dark mb-3" style="font-weight: bold; display: inline-block;">Subject: </p>
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("ContactSubject") %>'
                                Style="font-weight: normal; display: inline-block;"></asp:Label>
                            <p></p>
                            <p class="text-dark mb-3" style="font-weight: bold;">Message: </p>
                            <textarea class="form-control" rows="5" readonly
                                style="border-radius: 10px; border: 1px solid #ddd; background-color: #fff; color: #333;"><%# Eval("ContactMessage") %></textarea>
                            <div class="mt-3 text-end">
                                <br />
                                <a href="MessageDelete.aspx?id=<%# Eval(" ContactID") %>" class="btn btn-danger"
                                    style="width: 51px; border-radius: 5px;">Delete</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </form>
        </div>
    </asp:Content>