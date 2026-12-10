Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.12.242.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932534;
	b=iowpKt/NEGKYSPXuZT9nFhWqyZP8rrYZmamsw0L25H+d/ukroWVDRLYnY6GmxdWgTeuN
	 GWjdvSIY2rrWdo0Kv3bW1meDqspBIIRLUChdkRl7XC5RrmswJ4tUzLNfsK3WeneitYg8U
	 m/Wrg9RzCGr/DCN5kRkcPflIf2I+H0LK5vkPBoejA+M/cEfj/i25vQgAXM+4HewVBJmLE
	 I3yFlCg5nvQXZrj0n3w/v82eB6VkWav+6kjaoZ9w/Th6D3QGREkO0L6lmgljgRXD+HeRq
	 DKv/V1S8i1dUgTOpvRncXwRKrxWid3bwXOVty7n8c4qrSgM5Aq7qLdIKKt8bGdZcEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932534;
	h=DMARC-Filter:Received:DKIM-Signature:X-ME-Helo:X-ME-Auth:X-ME-Date:
	 X-ME-IP:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o792ie8RKorhYxfJJbLhln4dnxWpacUk9RrLUJZe4j8=;
	b=A/GH2o/tUtBCdjoCzNB4g057jH76QbPNyBwQSxtDB9Kuq4kTfsquRfQYjA0alFVzpM+W
	 pXN2fN0z9/T/sCB7KgyRT3MLWcb5F2s3FfG95CaR3aCZ51Sw5zma6HuS/MQvAZVpSTv15
	 Jpo2MT+qH0Jurikvm+4UnIba5AcfvAJyUR/uEwcxzIxQQD7HHx7z2fbqDSeLLyPASZhzY
	 eH688udbzCYb8X3LBK7wLnyS8t6nivIchX7q0UXBtKjvb8bcAny1XqXgEIq+ZJ6uX8MEz
	 vTfPWYH0ShaUIjTZasEAxePTCjlIehovsn+yijJ61VpKjSZZOlMU4xIp396CVT8cGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wanadoo.fr;
	spf=pass smtp.mailfrom=wanadoo.fr;
	dkim=pass header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=sWptGLwW;
	arc=none smtp.remote-ip=80.12.242.67
Received: from smtp.smtpout.orange.fr (smtp-67.smtpout.orange.fr [80.12.242.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46FF606A31A;
	Thu, 10 Dec 2026 19:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wanadoo.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wanadoo.fr header.i=@wanadoo.fr header.a=rsa-sha256 header.s=t20230301 header.b=sWptGLwW
Received: from device-42.home ([IPv6:2a01:cb10:785:b00:9f13:a1ff:dc18:901b])
	by smtp.orange.fr with ESMTPSA
	id bkEZxERlpDxV3bkEZxPOZ3; Thu, 10 Dec 2026 20:55:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wanadoo.fr;
	s=t20230301; t=1796932524;
	bh=o792ie8RKorhYxfJJbLhln4dnxWpacUk9RrLUJZe4j8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=sWptGLwW9SvzlbBDlbwXkTvAtPCgM8N7zYPbbPQQEijws719t1DtjaykAt/Ux2QKQ
	 kwekYz1tlOwCbg8+Qf+hmGp9Tk/Qk4Rret6tKHayK4w66qPBmKE5SbhaqeP1Fb/+1W
	 Rkdp4qFpZ7PBEVhYQRVaeUtdw0+lpgrnNQT958HhIV+iC3EpTVZWQO3ON78pKnci2O
	 E0QNhiBASESTGPuH4OIM5HIsravl8nbZIFiCDk9RBFVhJ9Qjo+YT8p0Q9qDAPrIv+K
	 laeNiEDtqlvU4RZxPI1zQeWOFAA8RZWCFE0GuND74Qex9iAUYWm7SD2ceS6ROxeDWt
	 UOFXpiVPK5qrw==
X-ME-Helo: device-42.home
X-ME-Auth: Y2hyaXN0b3BoZS5qYWlsbGV0QHdhbmFkb28uZnI=
X-ME-Date: Thu, 10 Dec 2026 20:55:24 +0100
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
Subject: [PATCH] scsi: ufs: Constify struct ufs_hba_variant_ops
Date: Thu, 10 Dec 2026 20:55:11 +0100
Message-ID: <c351653b340c576070c8654cbd626562a66b49df.1796932493.git.christophe.jaillet@wanadoo.fr>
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
---
 drivers/ufs/host/tc-dwc-g210-pltfrm.c |  4 ++--
 drivers/ufs/host/ufs-amd-versal2.c    |  2 +-
 drivers/ufs/host/ufs-exynos.c         |  2 +-
 drivers/ufs/host/ufs-starfive.c       |  2 +-
 drivers/ufs/host/ufshcd-pci.c         | 14 +++++++-------
 5 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/host/tc-dwc-g210-pltfrm.c b/drivers/ufs/host/tc-dwc-g210-pltfrm.c
index 454ac88c357d..10a139dd8a0a 100644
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

