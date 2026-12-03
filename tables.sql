USE FurnitureForU;

create table typesOfRooms (
	Id int identity(1, 1) primary key,
	nameOfRoom nvarchar(50) not null unique,
	description nvarchar(100) not null
);

create table groupOfProducts (
	Id int identity(1,1) primary key,
	roomTypeId int not null references typesOfRooms(Id),
	groupName nvarchar(50) not null
);

create table subCategories (
	Id int identity(1,1) primary key,
	groupId int not null references groupOfProducts(Id),
	subCategoryName nvarchar(50) unique not null
);

create table products (
	Id int identity(1,1) primary key,
	subCategoryId int not null references subCategories(Id),
	furnitureName nvarchar(100) not null unique,
	furniturePrice decimal(10, 2) not null,
	productionTimeInHours decimal(6,2) not null,
	numOfReserved int not null,
	minimalAmount int not null,
	deliveryTimeInDays int not null,
	isAvailableForSale bit not null default 1 --boolean value
);

create table parts (
	Id int identity(1,1) primary key,
	partName nvarchar(100) not null unique,
	partType nvarchar(100) not null,
	minimalAmount int not null,
	deliveryTimeInDays int not null,
	numInStock decimal(10,2) not null,
	isAvailable bit not null default 1
);

create table productParts (
	Id int identity(1,1) primary key,
	productId int not null references products(Id),
	partId int not null references parts(Id),
	howManyRequired int not null,
	unique(productId, partId)
);

create table employees (
	Id int identity(1,1) primary key,
	firstName nvarchar(100) not null,
	middleName nvarchar(100),
	lastName nvarchar(100) not null,
	position nvarchar(100) not null,
	phoneNumber nvarchar(100) unique not null,
	email nvarchar(100) unique not null,
	hourlyRate decimal(10,2) not null,
	maxHoursDaily decimal(4,2) default 8.00 not null,
	isEmployed bit default 1 not null
);

create table customers (
	Id int identity(1,1) primary key,
	customerType nvarchar(20) not null,
	firstName nvarchar(100) null,
	middleName nvarchar(100) null,
	lastName nvarchar(100) null,
	companyName nvarchar(100) null,
	nip nvarchar(10) null,
	phoneNumber nvarchar(20) unique not null,
	email nvarchar(100) unique not null,
	street nvarchar(100) not null,
	postalCode nvarchar(10) not null,
	city nvarchar(100) not null
	--registeredAt date not null default getdate()
);

create table discounts (
	Id int identity(1,1) primary key,
	discountType nvarchar(100) unique not null,
	minOrderAmount decimal(10,2) not null,
	discountInPercent decimal(4,2) not null,
	isAvailable bit default 1 not null
);

create table orders (
	Id int identity(1,1) primary key,
	customerId int not null references customers(Id),
	discountId int null references discounts(Id),
	orderDate date not null default getdate(),
	estimatedDeliveryDate date,
	extraServiceIncluded bit not null default 0,
	extraServicePrice decimal(10,2) not null default 0,
	orderStatus nvarchar(100) not null
);

create table orderItems (
	Id int identity(1,1) primary key,
	orderId int not null references orders(Id),
	productId int not null references products(Id),
	quantity int not null,
	unitPrice decimal(10, 2) not null,
	unique(orderId, productId)
);
	Id int identity(1,1) primary key,
	orderId int not null references orders(Id),
	productId int not null references products(Id),
	quantity int not null,
	unitPrice decimal(10, 2) not null
);

create table payments (
	Id int identity(1,1) primary key,
	orderId int not null references orders(Id),
	paidAmount decimal(10,2) not null,
	paymentStatus nvarchar(100) not null,
	paymentDate date default getDate(),
	paymentMethod nvarchar(100) not null
);

create table shippingStatus (
	Id int identity(1,1) primary key,
	orderId int not null unique references orders(Id),
	deliveryMethod nvarchar(100) not null,
	deliveryAddress nvarchar(200) not null,
	deliveryCost decimal(10,2) not null default 0,
	shipDate date null,
	deliverDate date null,
	shipStatus nvarchar(100) not null
);

create table productionPlan (
	Id int identity(1,1) primary key,
	productId int not null references products(Id),
	employeeId int not null references employees(Id),
	orderItemId int null references orderItems(Id),
	quantity int not null,
	startDate date not null,
	plannedEndDate date not null,
	productionStatus nvarchar(50) not null
);

create table complaints (
	Id int identity(1,1) primary key,
	orderItemId int not null references orderItems(Id),
	reportDate date not null default getdate(),
	reason nvarchar(255) not null,
	complaintStatus nvarchar(50) not null,
	verdict nvarchar(100) null
);

create table suppliers (
	Id int identity(1,1) primary key,
	companyName nvarchar(100) not null,
	nip nvarchar(10) not null unique,
	phoneNumber nvarchar(20) not null unique,
	email nvarchar(100) not null unique,
	street nvarchar(100) not null,
	postalCode nvarchar(10) not null,
	city nvarchar(100) not null
	country nvarchar(100) not null
);

create table supplyOrders (
	Id int identity(1,1) primary key,
	supplierId int not null references suppliers(Id),
	partId int not null references parts(Id),
	quantity int not null,
	unitPrice decimal(10,2) not null,
	orderDate date not null default getdate(),
	expectedDeliveryDate date not null,
	actualDeliveryDate date null,
	deliveryStatus nvarchar(50) not null
);