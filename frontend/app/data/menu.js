export const allMenuItems = [
  {
    title: "Dashboard",
    icon: "IconLayoutDashboardFilled",
    to: "/",
    roles: [1, 2, 3],
  },
  {
    title: "Data Pegawai",
    icon: "IconUserFilled",
    to: "/pegawai",
    roles: [1, 2, 3],
  },
  {
    title: "Tunjangan",
    icon: "IconDatabaseFilled",
    roles: [2, 3],
    children: [
      {
        title: "Setting Tunjangan Transport",
        to: "/tunjangan/setting",
        roles: [3],
      },
      {
        title: "Tunjangan Transport",
        to: "/tunjangan/transport",
        roles: [2, 3],
      },
    ],
  },
  {
    title: "Manajemen User",
    icon: "IconUsers",
    roles: [1],
    children: [
      {
        title: "Manajemen Role",
        to: "/user/role",
        roles: [1],
      },
      {
        title: "Manajemen User",
        to: "/user/manage",
        roles: [1],
      },
    ],
  },
  {
    title: "Log Aktifitas",
    icon: "IconHistory",
    to: "/log",
    roles: [1],
  },
];

export const getMenuByRole = (idRole) => {
  return allMenuItems
    .filter((item) => item.roles.includes(idRole))
    .map((item) => {
      if (item.children) {
        return {
          ...item,
          children: item.children.filter((child) =>
            child.roles.includes(idRole)
          ),
        };
      }
      return item;
    })
    .filter((item) => !item.children || item.children.length > 0);
};