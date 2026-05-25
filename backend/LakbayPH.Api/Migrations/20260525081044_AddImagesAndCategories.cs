using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace LakbayPH.Api.Migrations
{
    /// <inheritdoc />
    public partial class AddImagesAndCategories : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "Emoji",
                table: "TripStop",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "CoverEmoji",
                table: "Trips",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "PlaceName",
                table: "Reviews",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "UserAvatarEmoji",
                table: "Reviews",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "CoverEmoji",
                table: "Places",
                type: "nvarchar(10)",
                maxLength: 10,
                nullable: false,
                defaultValue: "");

            migrationBuilder.AddColumn<string>(
                name: "CoverImageUrl",
                table: "Places",
                type: "nvarchar(1000)",
                maxLength: 1000,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "ImageUrls",
                table: "Places",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "[]");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Emoji",
                table: "TripStop");

            migrationBuilder.DropColumn(
                name: "CoverEmoji",
                table: "Trips");

            migrationBuilder.DropColumn(
                name: "PlaceName",
                table: "Reviews");

            migrationBuilder.DropColumn(
                name: "UserAvatarEmoji",
                table: "Reviews");

            migrationBuilder.DropColumn(
                name: "CoverEmoji",
                table: "Places");

            migrationBuilder.DropColumn(
                name: "CoverImageUrl",
                table: "Places");

            migrationBuilder.DropColumn(
                name: "ImageUrls",
                table: "Places");
        }
    }
}
