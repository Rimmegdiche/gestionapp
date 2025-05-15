// app/javascript/theme_navigation.js
document.addEventListener("DOMContentLoaded", function () {
  document.addEventListener("ajax:success", function (event) {
    const [data] = event.detail;

    if (!data || !data.file) return;

    const imagePath = `/assets/${data.file}`;

    document.querySelector("img.img-fluid").setAttribute("src", imagePath);
    document.querySelector("h2.text-center").textContent = data.name;

    const items = document.querySelectorAll(".list-group-item");
    if (items.length >= 4) {
      items[0].innerHTML = `<strong>Image ID:</strong> ${data.image_id}`;
      items[1].innerHTML = `<strong>Valeur moyenne:</strong> ${data.common_ave_value}`;
      items[2].innerHTML = `<strong>Vous avez déjà évalué:</strong> ${data.user_valued ? "Oui" : "Non"}`;
      items[3].innerHTML = `<strong>Votre évaluation:</strong> ${data.value}`;
    }

    document.querySelector("input[name=image_id]").value = data.image_id;
    document.querySelector("input[name=theme_id]").value = data.theme_id;
    document.querySelector("select[name=value]").value = data.value;
  });
});
