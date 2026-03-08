<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true"
    CodeBehind="ListProducts.aspx.cs" Inherits="Sahidencom.ListCars" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <form id="form1" runat="server">
            <asp:Label ID="lblMessage" runat="server" Visible="False"></asp:Label>
            <br />
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" RepeatColumns="3">
                <ItemTemplate>
                    <!-- Box for Product Information -->
                    <div class="product-box">
                        <table class="product-table" style="width: 100%;">
                            <tr>
                                <td>
                                    <asp:Label ID="Label1" runat="server" Text='<%#Eval("CategoryName") %>'></asp:Label>
                                    /
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label9" runat="server" Text='<%#Eval("ProductTitle") %>'
                                        CssClass="product-title"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%#Eval("ProductPhoto") %>'
                                        CssClass="product-image" />
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label3" runat="server" Text='<%#Eval("ProductDescription") %>'
                                        CssClass="product-description"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("ProductPrice", "{0:N0}") %>'
                                        CssClass="product-price"></asp:Label> TL
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label5" runat="server" Text='<%#Eval("FirstName") %>'
                                        CssClass="product-info"></asp:Label>
                                    <asp:Label ID="Label10" runat="server" Text='<%#Eval("LastName") %>'
                                        CssClass="product-info"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label6" runat="server" Text='<%#Eval("UserPhoneNumber") %>'
                                        CssClass="product-info"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td style="height: 20px"></td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label7" runat="server" Text='<%#Eval("ProductCreatedAt") %>'
                                        CssClass="product-info"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </form>

        <style>
            /* Ürün kutuları için Flexbox düzeni */
            .product-box {
                border: 1px solid #ddd;
                padding: 20px;
                margin-bottom: 20px;
                border-radius: 5px;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
                box-sizing: border-box;
            }

            /* Fotoğraf boyutlarını sabitle */
            .product-image {
                width: 100%;
                height: auto;
                max-height: 200px;
                /* Fotoğraf boyutunu sınırlamak için */
                object-fit: contain;
                /* Fotoğrafın tamamı görünür */
            }

            /* Başlık stilini düzenle */
            .product-title {
                font-size: 18px;
                /* Başlık boyutunu büyüt */
                font-weight: bold;
                /* Başlık kalın olsun */
                color: #333;
                /* Koyu renk başlık */
                margin-bottom: 10px;
                /* Başlık ile diğer metin arasında boşluk */
            }

            /* Ürün açıklaması için stil */
            .product-description {
                font-size: 14px;
                color: #555;
                /* Açıklama metni için daha açık gri */
                margin-bottom: 15px;
                /* Açıklama ile fiyat arasında boşluk */
            }

            /* Fiyat için stil */
            .product-price {
                font-size: 16px;
                font-weight: bold;
                /* Fiyatı vurgulamak için kalın */
                color: #e74c3c;
                /* Kırmızı renk fiyatı belirgin kılar */
                margin-bottom: 10px;
            }

            /* Diğer metinler için stil */
            .product-info {
                font-size: 12px;
                /* Daha küçük yazı boyutu */
                color: #777;
                /* Daha açık gri metin rengi */
            }

            /* DataList için her satırda 3 ürün */
            #DataList1 {
                display: flex;
                flex-wrap: wrap;
                justify-content: space-between;
            }

            /* Her bir ürün için kutu genişliği */
            #DataList1 .product-box {
                width: 30%;
                /* 3 kutu yan yana */
                box-sizing: border-box;
            }

            /* Ekran küçükse, ürünler alt alta sıralanır */
            @media (max-width: 768px) {
                #DataList1 .product-box {
                    width: 100%;
                }
            }
        </style>
    </asp:Content>