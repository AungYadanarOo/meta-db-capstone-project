from PIL import Image, ImageDraw, ImageFont


def draw_box(draw, x, y, w, h, title, fields, fill=(245, 247, 250), outline=(52, 73, 94), text_color=(22, 22, 22)):
    draw.rounded_rectangle((x, y, x + w, y + h), radius=12, fill=fill, outline=outline, width=2)
    draw.text((x + 14, y + 10), title, fill=text_color, font=ImageFont.load_default())
    line_y = y + 32
    for field in fields:
        draw.text((x + 14, line_y), field, fill=text_color, font=ImageFont.load_default())
        line_y += 18


def make_er_diagram(path):
    width, height = 1300, 700
    img = Image.new('RGB', (width, height), color=(255, 255, 255))
    draw = ImageDraw.Draw(img)

    draw_box(draw, 70, 100, 280, 220, 'Customers', [
        'customer_id PK',
        'first_name',
        'last_name',
        'phone',
        'email'
    ])

    draw_box(draw, 470, 100, 300, 220, 'Bookings', [
        'booking_id PK',
        'customer_id FK',
        'table_id FK',
        'booking_date',
        'booking_time',
        'number_of_guests',
        'booking_status'
    ])

    draw_box(draw, 900, 100, 300, 220, 'Tables', [
        'table_id PK',
        'table_number',
        'seating_capacity'
    ])

    draw_box(draw, 470, 420, 320, 220, 'Orders', [
        'order_id PK',
        'booking_id FK',
        'item_id FK',
        'quantity',
        'order_status'
    ])

    draw_box(draw, 900, 420, 300, 220, 'MenuItems', [
        'item_id PK',
        'item_name',
        'category',
        'price'
    ])

    # Relationships
    draw.line((350, 210, 470, 210), fill=(61, 90, 128), width=3)
    draw.text((380, 190), '1:N', fill=(61, 90, 128), font=ImageFont.load_default())

    draw.line((770, 210, 900, 210), fill=(61, 90, 128), width=3)
    draw.text((820, 190), '1:N', fill=(61, 90, 128), font=ImageFont.load_default())

    draw.line((620, 320, 620, 420), fill=(61, 90, 128), width=3)
    draw.text((630, 350), '1:N', fill=(61, 90, 128), font=ImageFont.load_default())

    draw.line((790, 520, 900, 520), fill=(61, 90, 128), width=3)
    draw.text((820, 500), '1:N', fill=(61, 90, 128), font=ImageFont.load_default())

    draw.text((430, 40), 'Little Lemon ER Diagram', fill=(11, 11, 11), font=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf', 30))
    img.save(path)


def make_tableau_dashboard(path):
    width, height = 1400, 900
    img = Image.new('RGB', (width, height), color=(248, 250, 252))
    draw = ImageDraw.Draw(img)

    # Main title
    draw.text((40, 30), 'Little Lemon Tableau Dashboard', fill=(15, 23, 42), font=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf', 32))

    # Charts boxes
    chart_specs = [
        (40, 90, 600, 300, 'Bookings by Day', 'Daily trends and guest counts'),
        (660, 90, 1300, 300, 'Popular Menu Items', 'Top quantities sold'),
        (40, 420, 600, 760, 'Booking Status', 'Confirmed / Pending / Cancelled'),
        (660, 420, 1300, 760, 'Average Guests', 'Per booking analysis')
    ]

    for x, y, x2, y2, title, subtitle in chart_specs:
        draw.rounded_rectangle((x, y, x2, y2), radius=18, fill=(255, 255, 255), outline=(203, 213, 225), width=2)
        draw.text((x + 22, y + 18), title, fill=(17, 24, 39), font=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf', 22))
        draw.text((x + 22, y + 52), subtitle, fill=(71, 85, 105), font=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf', 16))

        # render some simple bars/lines in each box
        if 'Bookings' in title:
            xs = [x + 60, x + 170, x + 280, x + 390, x + 500]
            ys = [y + 200, y + 170, y + 150, y + 190, y + 120]
            for xx, yy in zip(xs, ys):
                draw.rectangle((xx, yy, xx + 40, y + 230), fill=(59, 130, 246))
        elif 'Popular' in title:
            items = [(x + 70, y + 200, 'Greek'), (x + 180, y + 150, 'Burger'), (x + 290, y + 170, 'Salad'), (x + 410, y + 120, 'Dessert')]
            for xx, yy, label in items:
                draw.rectangle((xx, yy, xx + 50, y + 220), fill=(16, 185, 129))
                draw.text((xx, y + 225), label, fill=(15, 23, 42), font=ImageFont.load_default())
        elif 'Status' in title:
            status = [(x + 80, 500, 60, 'Confirmed'), (x + 240, 560, 40, 'Pending'), (x + 400, 610, 30, 'Cancelled')]
            for sx, sy, barh, label in status:
                draw.rectangle((sx, sy, sx + 120, sy + barh), fill=(59, 130, 246))
                draw.text((sx, sy + 12), label, fill=(15, 23, 42), font=ImageFont.load_default())
        else:
            for i in range(5):
                draw.line((x + 60 + i * 90, y + 180, x + 140 + i * 90, y + 120 - i * 10), fill=(168, 85, 247), width=4)

    img.save(path)


if __name__ == '__main__':
    make_er_diagram('/Users/aungyadanaroo/Library/CloudStorage/OneDrive-UniversityofthePeople/BSc Computer Science/Meta Database/docs/little_lemon_er_diagram.png')
    make_tableau_dashboard('/Users/aungyadanaroo/Library/CloudStorage/OneDrive-UniversityofthePeople/BSc Computer Science/Meta Database/docs/little_lemon_tableau_dashboard.png')
    print('Generated PNG assets successfully.')
