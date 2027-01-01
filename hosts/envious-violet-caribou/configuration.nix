{ lib, ... }: {
  imports = [
    ./disko.nix
    ./networking.nix
    ../../users/fortibrine.nix
    ../../profiles/netbird.nix
    ../../profiles/podman.nix
    ../../common/bundle.nix
  ];

  boot.loader.grub.enable = true;

  age.identityPaths = [
    "/etc/age/identity"
    "/etc/ssh/ssh_host_ed25519_key"
  ];

  users.users.fortibrine.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ1cbhsiwj3UH6uhWggvYxgAISWgH18IjJu5DSamWJN0 fortibrine@opensuse"
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAa7MylHg5DvToZ7hlfIj+7zeXrlPF9sbH+Z7VkHvjKQvcWIDMP3P+SgYYL8M1Dy8i1pP5hY7rUgde7sKGpbx0OuBl5G7jvUTUwYmmZ+qSV9pQ3yTgJF5mlvFmjIiq0PpwHW62XbPvT3WxRtm6zybxNl8l7JBmxFWXeV62o6Ik+YMzNlOrFBdI5lo1qEXt7dlZapg4kofZrbD9e5eQiWV7NpJ9jMxQmpvStSE2sCz7A6dOYsohjcQsIPYidz+DNYfrpQEPvq36GUwoomBlXzK8deaeWE+MXTl7OCR0RB8zmf/sXZTIwniUm/Czy84e6WHXz6F4bGwai9cIpt7SuGGIklh/zuDlhnMBBG0Hk3uOA8JJ1hdQd/wzdFaawGuWpaxW58E6aUq5meJkKOS3i9rwI1tmVheZhEt03dnGHsvTA5uKkS/8T15XkzqcJBG+KJzsKXTofLiFM7ftqNGD3CmenCfynAE8AfynGOU8eEnJb8TfwKzV4DJPGwxthor+ttJO91TYxAdwDDZENup6JGN+wi/SiF9mF/UCc6iD6K379SL9CkaklC/uuffoMnhm6TOOi4H44C8v8U1jCv42Djwflr7Y3yknbFDr4LztgAAqJ+aS7n8+lbWQDG/k9/1v855C2jiBnZAEVHGes2+dxnfX7jX8Dl86B84Rmwi8kZiZ8crepQTo/Yd7RZ3f6mNS2VDWjQPExszyf4VV1VuOvz9HC6jfr6aJHQomTe7EGIVsQ/Oz+FWJA025+8zUR5Msm3sfszcHP8eH2qVugsX+KMar7TO+/CTiIf0EbJe1LOxyHLocPiA6Oo8W4XcaUz6Z0Mfrfu8BVD10u8AMLx/3fOXLfKAse0q74XPDvrJIfofJfmeUgOsSW4nvPo4vouQogwlAi5gMzqam5wDzz2AFXTOQ6kjnXSaDz++NdWtjk7LcHB6pWV4fg9SDSFPTvZboBhRyS9PYjdm9wuo3fXKcYBnVOXpmQeSDwYrnr+izHSgLe/lfqIqV8dZ0nem/COh/MGjGGbzvW6DeMztrUWQ21I3zkL2K25ZYFCwNZFwv3+U2i0kzJ+FoloKgRj4qEvM5Kjo1APLMUzMZsapdCsUYaLGt+rbvvvhsv+6HhgXyIofoMG0F89QzxYM0lzvdzZBI7ms0/QVGxLYt34uLGDJHzMg9S+EYru2Se4MWT8Mr5BbCLeg8pO+VlGDEtoi3Hq8yWYDmgxNJmlx134QlBZsya6SBoJu74X8Rdz3Lv2zfthuhiXkKin/0O2rIJJu+oPPqu0L2FSswDv1d9yzwWcSv1JwYfmY5VHMZidZHNrA0Zc296/AdDQpXYMwqqYEuFl1+pTPu/9Md4Hfv8p/PJ2F1wjGPEtVTFZVu8gsOKdwEpdY1KOT+rL07zsJd2aE3F1dXtC+cVUcIu2s+xGH/X9Q6F5b9BqK6tHsgxVLbvA4GS3dGmzvepS3LH8HRRfxEdvrqcPk9PuRkj1OjMugy7qVSVz475RZ3PMmjdrd9t2Fy7URHEXODsx9iU4kYHECNg5pTa/w3xZha2pi751vV+ui9U3lU3ZGeGC/EWgL1lzN6LJVvKCUHsCOl6yhbnPUZxPDktTz1rfsgYUtKHEAbBpqmVJKORtAGzOJJ0bHcjTebC7DoFGF2sUCF1wZJlNf3FlAoUmxgfSFKzxRHVVEoyXzPpmBH5jOOHJZjW/ZjlIW/I6TU6ZmP5HDgbg6xhtK6IWtEpOunrOzSjI6EAeQputz1KvxLNPq382JjX8iXRApIlcIhFkOkrT/858Te5eA/h6R/orbl"
  ];
  networking.hostName = "envious-violet-caribou";
  time.timeZone = "Europe/UTC";

  services.openssh.openFirewall = lib.mkForce false;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.05";

}
