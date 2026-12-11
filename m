Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004578;
	b=cqatbY+M1LDrsaoBAX5ts2rMXzuOVe+wGHMPz8gV0BrycOdSWgX3x7mn6Up2wEsk725B
	 TbYnpCVEOAGzOGMR9KBCPbWMEsauI/R5hDERQAr7SOdomQQdOwGqKd37kjPrIbqcBZwqA
	 9DxdZNOcAcjzq7ngYIKHsjzcHgDWKT6LgcYUS2kfN1By5DfjgjCjCm9VTL7OFbLr5QxZ2
	 ve6W2nmu2Whk2RAhALrVUsrRcNF0q8iTFY+egjr7uNj5kafDtu+8V9wxsHKqQQu2KvbTY
	 +zi/l/SUDs0RCthNkgnSni7iCkx4Xcv5RPdx9zul0nPbsU5yTisvQy2eBID1IL5WI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004578;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1Xj1MhcMrHQVV59n8PD6K2JvBjImEbjI6rANICnF6k=;
	b=ZR/TXA53vWtPW7+Yvwpr3aa3jszjmHmCZB4sfXarTAZYhvwBYq4Bx8aFXUrnpbSSScji
	 U56HyESBCikPOVLzSboVs/Bimg4raVbu41m3+oHVWljIEM4kqxEDJdFnY33c6D0KnMeq/
	 9Yo2nJxoNa/5cGO/ltnr7nAv9pv0seBCKRVibG8Kb6XOH9j8Q3iFAFuROIcfsppyRFRfL
	 amsQ48hzgANlP5GE84SJSrJY2u7vZovFvU9xFKPBDrba/Ud3bkvqLojVb/VrDnZllo03a
	 MmrARWPVVV3sM0sRtG6LvCvzrmeg7uS9kByOKRuG7rp874nVWJpVbapFKjk11afZx8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=tT848vFg;
	arc=none smtp.remote-ip=80.12.242.15
Received: from smtp.smtpout.orange.fr (smtp-15.smtpout.orange.fr [80.12.242.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757CE606A325;
	Fri, 11 Dec 2026 15:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=tT848vFg
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id c2yXxvGBEmQ55c2yYxw1Au; Fri, 11 Dec 2026 16:56:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1797004569;
	bh=i1Xj1MhcMrHQVV59n8PD6K2JvBjImEbjI6rANICnF6k=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=tT848vFgpo3nDms+KB+/G26zuhazNS0PRKSuhLbV1mWp8i09Ih02uVvrl4JGc+Pqy
	 DTVAwgXe/icMQax1Bj8zIB02IyCzSz03ckimu2V99TI3fdQX9UUs4uevaY+e+lDkIE
	 m9JO/x7WIL70C2uB3fz/cplaM6Va35jos1aJnQOpEIPi/FYCaZefWwwsuera8TWttr
	 Zy7Adi0STBwkxjIwHBWqTtCWfUjxnca+6mWfDzzceFd5w6//7pfVGZ8UiYgwnk4XXv
	 GCfnyjUQpTDPiCnRW6jyuTC6lhUkD1MobpiuGmJWsdCu+ynOXW5bm3ynWH8rAACNbN
	 MvzT1VAA9bU1g==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Fri, 11 Dec 2026 16:56:09 +0100
X-ME-IP: 2a01:cb10:785:b00:9f13:a1ff:dc18:901b
From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
To: Pedro Sousa <pedrom.sousa@synopsys.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	Ajay Neeli <ajay.neeli@amd.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
Date: Fri, 11 Dec 2026 16:55:55 +0100
Message-ID: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

'struct ufs_hba_variant_ops' is not modified in these drivers.

Constifying these structures moves some data to a read-only section, so
increases overall security, especially when the structure holds some
function pointers.

On a x86_64, with allmodconfig, as an example:
Before:
======
   text	   data	    bss	    dec	    hex	filename
  19751	   6896	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o

After:
=====
   text	   data	    bss	    dec	    hex	filename
  21671	   4976	      0	  26647	   6817	drivers/ufs/host/ufshcd-pci.o

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
---
Compile tested only.

Changes in v2:
  - Improve some casting in tc_dwc_g210_pltfm_probe()   [Bart Van Assche]

v1: https://lore.kernel.org/lkml/c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr/
---
 drivers/ufs/host/tc-dwc-g210-pltfrm.c |  8 ++++----
 drivers/ufs/host/ufs-amd-versal2.c    |  2 +-
 drivers/ufs/host/ufs-exynos.c         |  2 +-
 drivers/ufs/host/ufs-starfive.c       |  2 +-
 drivers/ufs/host/ufshcd-pci.c         | 14 +++++++-------
 5 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..4a7f5f5453d2 100644
--- a/drivers/ufs/host/tc-dwc-g210-pltfrm.c
+++ b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
@@ -21,13 +21,13 @@
 /*
  * UFS DWC specific variant operations
  */
-static struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
+static const struct ufs_hba_variant_ops tc_dwc_g210_20bit_pltfm_hba_vops = {
 	.name                   = "tc-dwc-g210-pltfm",
 	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 	.phy_initialization = tc_dwc_g210_config_20_bit,
 };
 
-static struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
+static const struct ufs_hba_variant_ops tc_dwc_g210_40bit_pltfm_hba_vops = {
 	.name                   = "tc-dwc-g210-pltfm",
 	.link_startup_notify	= ufshcd_dwc_link_startup_notify,
 	.phy_initialization = tc_dwc_g210_config_40_bit,
@@ -55,11 +55,11 @@ static int tc_dwc_g210_pltfm_probe(struct platform_device *pdev)
 {
 	int err;
 	const struct of_device_id *of_id;
-	struct ufs_hba_variant_ops *vops;
+	const struct ufs_hba_variant_ops *vops;
 	struct device *dev = &pdev->dev;
 
 	of_id = of_match_node(tc_dwc_g210_pltfm_match, dev->of_node);
-	vops = (struct ufs_hba_variant_ops *)of_id->data;
+	vops = of_id->data;
 
 	/* Perform generic probe */
 	err = ufshcd_pltfrm_init(pdev, vops);
diff --git a/drivers/ufs/host/ufs-amd-versal2.c b/drivers/ufs/host/ufs-amd-versal2.c
index 299486bff568..29f2b72a3128 100644
--- a/drivers/ufs/host/ufs-amd-versal2.c
+++ b/drivers/ufs/host/ufs-amd-versal2.c
@@ -428,7 +428,7 @@ static int ufs_versal2_pwr_change_notify(struct ufs_hba *hba, enum ufs_notify_ch
 	return ret;
 }
 
-static struct ufs_hba_variant_ops ufs_versal2_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_versal2_hba_vops = {
 	.name			= "ufs-versal2-pltfm",
 	.init			= ufs_versal2_init,
 	.link_startup_notify	= ufs_versal2_link_startup_notify,
diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e01467a9b..eaef2b83ce65 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -2120,7 +2120,7 @@ static const struct ufs_hba_variant_ops ufs_hba_exynos_ops = {
 	.fill_crypto_prdt		= exynos_ufs_fmp_fill_prdt,
 };
 
-static struct ufs_hba_variant_ops ufs_hba_exynosauto_vh_ops = {
+static const struct ufs_hba_variant_ops ufs_hba_exynosauto_vh_ops = {
 	.name				= "exynosauto_ufs_vh",
 	.init				= exynosauto_ufs_vh_init,
 	.link_startup_notify		= exynosauto_ufs_vh_link_startup_notify,
diff --git a/drivers/ufs/host/ufs-starfive.c b/drivers/ufs/host/ufs-starfive.c
index de7a882d29f2..b20bef98f3fe 100644
--- a/drivers/ufs/host/ufs-starfive.c
+++ b/drivers/ufs/host/ufs-starfive.c
@@ -232,7 +232,7 @@ static int ufs_starfive_hce_enable_notify(struct ufs_hba *hba,
 	return 0;
 }
 
-static struct ufs_hba_variant_ops ufs_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_hba_vops = {
 	.name                   = "ufs_starfive_platform",
 	.init			= ufs_starfive_init,
 	.exit			= ufs_starfive_exit,
diff --git a/drivers/ufs/host/ufshcd-pci.c b/drivers/ufs/host/ufshcd-pci.c
index be6ad88b4f2f..a47182802202 100644
--- a/drivers/ufs/host/ufshcd-pci.c
+++ b/drivers/ufs/host/ufshcd-pci.c
@@ -534,14 +534,14 @@ static int ufs_qemu_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
-static struct ufs_hba_variant_ops ufs_qemu_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_qemu_hba_vops = {
 	.name                   = "qemu-pci",
 	.get_hba_mac		= ufs_qemu_get_hba_mac,
 	.mcq_config_resource	= ufs_qemu_mcq_config_resource,
 	.op_runtime_config	= ufs_qemu_op_runtime_config,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_common_init,
 	.exit			= ufs_intel_common_exit,
@@ -549,7 +549,7 @@ static struct ufs_hba_variant_ops ufs_intel_cnl_hba_vops = {
 	.resume			= ufs_intel_resume,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_ehl_init,
 	.exit			= ufs_intel_common_exit,
@@ -557,7 +557,7 @@ static struct ufs_hba_variant_ops ufs_intel_ehl_hba_vops = {
 	.resume			= ufs_intel_resume,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_lkf_init,
 	.exit			= ufs_intel_common_exit,
@@ -569,7 +569,7 @@ static struct ufs_hba_variant_ops ufs_intel_lkf_hba_vops = {
 	.device_reset		= ufs_intel_device_reset,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
 	.name			= "intel-pci",
 	.init			= ufs_intel_adl_init,
 	.exit			= ufs_intel_common_exit,
@@ -578,7 +578,7 @@ static struct ufs_hba_variant_ops ufs_intel_adl_hba_vops = {
 	.device_reset		= ufs_intel_device_reset,
 };
 
-static struct ufs_hba_variant_ops ufs_intel_mtl_hba_vops = {
+static const struct ufs_hba_variant_ops ufs_intel_mtl_hba_vops = {
 	.name                   = "intel-pci",
 	.init			= ufs_intel_mtl_init,
 	.exit			= ufs_intel_common_exit,
@@ -711,7 +711,7 @@ ufshcd_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		return err;
 	}
 
-	hba->vops = (struct ufs_hba_variant_ops *)id->driver_data;
+	hba->vops = (const struct ufs_hba_variant_ops *)id->driver_data;
 
 	err = ufshcd_init(hba, mmio_base, pdev->irq);
 	if (err) {
-- 
2.56.1

