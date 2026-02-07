using System.ComponentModel.DataAnnotations;

namespace SalesManagementSystem.ViewModels
{
    public class CreateOrderViewModel
    {
        public List<OrderItemViewModel> Items { get; set; } = new List<OrderItemViewModel>();
        
        [StringLength(500)]
        public string? Notes { get; set; }
        
        public decimal TotalAmount { get; set; }
    }

    public class OrderItemViewModel
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; } = string.Empty;
        public decimal UnitPrice { get; set; }
        
        [Required]
        [Range(1, int.MaxValue, ErrorMessage = "Quantity must be at least 1")]
        public int Quantity { get; set; }
        
        public decimal TotalPrice => UnitPrice * Quantity;
    }
}
