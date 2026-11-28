class ReusableFlechetteShellBox : ReusableAmmobox {
    default {
        scale 0.4;

        HDMagAmmo.insertTime 6;
        HDMagAmmo.extractTime 10;

        HDMagAmmo.maxPerUnit 20;
        HDMagAmmo.roundBulk ENC_SHELLLOADED;

        tag "$TAG_FLECHETTE_SHELL_BOX";
        Inventory.pickupMessage "$PICKUP_FLECHETTE_SHELL_BOX";
        HDPickup.refId HDLD_REUSABLE_FLECHETTESHELL_BOX;

        ReusableAmmobox.extractMax 4;
        ReusableAmmobox.fullSprite "SFBXA0";
        ReusableAmmobox.emptySprite "SFBXW0";
        ReusableAmmobox.roundSprite "SHF1A0";

        ReusableAmmobox.extractSound "boxes/extract/12gFlechetteShells";
        ReusableAmmobox.insertSound "boxes/insert/12gFlechetteShells";

        ReusableAmmobox.roundClass "HDFlechetteShellAmmo";
    }

    States {
        Spawn:
            SFBX A -1;
            stop;
        spawnempty:
            SFBX W -1 { brollsprite = true; brollcenter = true; roll = 180; }
            stop;
    }
}

class ReusableFlechetteShellBoxEmpty : ReusableAmmoboxEmpty {
    default {
        ReusableAmmoboxEmpty.boxClass "ReusableFlechetteShellBox";
    }
}
