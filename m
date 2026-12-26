Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285673;
	b=DkadQn7wQ55aUuhz9TtIGanPXTuyPwS8B3FGbMMDIvlHfjRjWTFXc1XpyFTIN81kjT63
	 qcrivE8QoIhew6OHPKOZBoHph3ZPj4KhllJ8J4k15aseiNx/DRk5MJQWGNkgzSeanObpg
	 ZenMGSDccykx/T54A30KDHZ7sRdR8SxFp8hrxzdLSdaV2w6GmP2M8D3pr75AfAHnCGM8g
	 CgsPyxcnPxHaR/XSOjXdsDCrPMbGqLL50kG8+PT/7uG5qTZarSJG/ueLiqWjDR5X1LIDp
	 LwnWF/WZymvwVZF9NzYMkDA6MqLxRAuJcGBkvPS224EDxF9VlkP0EeTjxG7r4hr2SFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285673;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZGW2O4g5J4neB9r9odfY0TkXHoEx5Yj7h+v2lB8kJrU=;
	b=P2F83LJhwNHpAJ6qEwEDLcqkSc+/5PFdJad8UU+f/UJIYrYlzU+yEejF5QKdPJ0qyW1i
	 8ryMP0Gq9GL7vmxaK+dtrX5ObP1x3dlNEW8WX+ynzY6sh7bDI67XJaC66Cj8oO/8GNv5Y
	 BzfufYi+HoxNgq/25q3jfvyMMYvX6vi3kl55tBEv6OHLD7B2X9k1q+TwPXQi/2nBbXD7P
	 9eKUCYp8H/EU+IN4ROmbjWQcWntz6q5RdIBXlQwrleVxT/Q+qF7DbUehQ68YdH61s7/5f
	 K8uWK6EnQO1aK9efav6SGCLWzAtEwiuWkF6ZTz3rVyMgmW5iaxpTAJZWzG/GXvhF1/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlFmuAlB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3116D606A33D;
	Sat, 26 Dec 2026 11:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlFmuAlB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285672;
	b=tZMHFbyHbnp0FCpHsePuefpcAsiv+f+9wx3ibEXyyZmSIynkZ6zk3ROnOyKtLXIhKz0c
	 B0Lng8TnMPtyDpoGlxmX/JmYOFTgWdV+TO9HABN0Z/Q2Rvzj33o5twX5uFiM6P5ajNJUi
	 q/7UEQxMUbRvoZfIjSNAmCXG6KVKnfv3amb3iLIa0wTxkbfzmYV8bv7+gzNTtI30XEwIR
	 MI3WpW+sa8zNhvh4IPckZcFD9KPkNNt/fD7KKSfzE+kxmMfza99rqtlAGLHe3FVxOkkKy
	 mec1aKBVt6GjG1aWqVM1lW74IJUUgUqWreGKTBK9VqtZSxZc+9yly2GGE1a5w47bvzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZGW2O4g5J4neB9r9odfY0TkXHoEx5Yj7h+v2lB8kJrU=;
	b=CxyuC4zfZIQmh0cy3U2Og+rMYPznlnz2iur+UzS3aay5FmIje3WyHnx/fIY4DNlLIyVG
	 fX88QRr3UOhacRSwimfaOJkePG03VL8lK4UMvT9nGAiHNzZEtoD1Yu0IFmhGBhg91Ri12
	 nLS6nVurofyYhQL69pOwyjrVBehYv3atRb/zfhHNeQhhQvD1f95i7K69qDPPahgeUYGnx
	 wqH2VtovXsmlTY6HUn7QMJ+Mhpx/1xuQyXNFqz7o8NnkAXC6avPVBBf5sFTa/T8PNHCSe
	 SayZmU7S45XL/R9qzb8Li1T0nRiFc5UaKtDQWIaIN4WpZHWxkmhdWPWevui/vNpUo9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CFA01F000DB;
	Sat, 26 Dec 2026 11:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285672;
	bh=ZGW2O4g5J4neB9r9odfY0TkXHoEx5Yj7h+v2lB8kJrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hlFmuAlBwpHtO9vysbsEDvtFE05Kop8frgxuG/u9qib4SYG+EJFGifzTZXk24z4CK
	 mRHhEZF4/eUZBZlooColYQQas9h9lhLa/JG9DQHMbISWE8Dagucrx4t/5yzwajMhKC
	 QW/z7lhNTU+4Ug3likUHWvDFJKSOlFm6qBeUbhauuF6VzuvrJa4GDXBXBUBYxtQSpb
	 9JYbGkMwnxOAUUJEFYQFAMK7a6MZqWhu5XRBtmviWOeWpW4YYGw1welYW/pNkQ0fL2
	 aaYnawly/8oIQd8IrAJfS37Z5af9WoKrS34Uiorb+bKYvRs+qZY7W3TdHikJCrZva4
	 1YEEcSVHqE0Tw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE45857C1C;
	Sat, 26 Dec 2026 11:47:51 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:52 +0000
Subject: [PATCH 2/2] scsi: ufs: exynos: Add Exynos7420 UFS support
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-scsi-ufs-exynos7420-v1-2-558d7df577f3@gmail.com>
References: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
In-Reply-To: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
To: krzk+dt@kernel.org, robh@kernel.org, 
 James.Bottomley@HansenPartnership.com, mkp@kernel.org, conor+dt@kernel.org, 
 peter.griffin@linaro.org, alim.akhtar@samsung.com
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, beanhuo@micron.com, 
 stanleyjhu@google.com, devicetree@vger.kernel.org, bvanassche@acm.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285670; l=7259;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=UI3jEpD8iSLI+xav+Cfg/tQ8sqy3IX0IxsdZDsHCdv4=;
 b=UOJHhAEPs3TUojpJtTxuaN2dLXzNWx+pZyiVJEoPmm+pIJm5soXpFj7wcRWrENlS24ju2UzAj
 RcDuJuLzPTGDEWKp7l3EjJWWwgR38iU//9H1bYMM7la6PvKt2QDYGSN
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

On Exynos7420, firmware owns the UFSP (UFS protector) register block at
0x15572000. Direct non-secure register accesses performed by the
existing Exynos7 exynos_ufs_config_smu() path cannot be used.

Add a dedicated exynos7420_ufs_drvs match entry with
EXYNOS_UFS_OPT_UFSPR_SMC_BYPASS. Existing EXYNOS_UFS_OPT_UFSPR_SECURE
cannot be reused because it skips configuring UFSP altogether and uses
different GS101 SMC IDs/arguments in the FMP hooks.

Change exynos_ufs_config_smu() to keep the EXYNOS_UFS_OPT_UFSPR_SECURE
early return first, disable and restore auto clock control around
either path, invoke the Exynos7420 SIP SMC calls (matching vendor
SMC_CMD_FMP=0xC2001810 with FMP_SECURITY=0x8, UFS_FMP=0x15572000,
FMP_DESC_OFF=0 and SMC_CMD_SMU=0xC2001820 with FMP_SMU_INIT=0,
FMP_SMU_OFF=0) to bypass encryption, log non-zero SMC return values,
and propagate them as -EIO. On exynos_ufs_resume(), also check
phy_power_on() and power the PHY back off if exynos_ufs_config_smu()
fails so phy->power_count remains balanced.

Unlike the vendor driver (which only logs SMC errors), returning -EIO
fails probe/resume immediately if firmware rejects the call.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 104 ++++++++++++++++++++++++++++++++++++------
 drivers/ufs/host/ufs-exynos.h |   1 +
 2 files changed, 92 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e014..96cdb3c 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -175,6 +175,20 @@ enum {
 #define UFSPSLUN0	0x208
 #define UFSPSCTRL0	0x20C
 
+/* Exynos7420 firmware interface matching vendor FMP/SMU SMC calls. */
+#define EXYNOS7420_SMC_FMP		\
+	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL, ARM_SMCCC_SMC_64, \
+			   ARM_SMCCC_OWNER_SIP, 0x1810)
+#define EXYNOS7420_SMC_SMU		\
+	ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL, ARM_SMCCC_SMC_64, \
+			   ARM_SMCCC_OWNER_SIP, 0x1820)
+#define EXYNOS7420_FMP_SECURITY		0x8
+#define EXYNOS7420_FMP_DESC_OFF		0x0
+#define EXYNOS7420_FMP_SMU_INIT		0x0
+#define EXYNOS7420_FMP_SMU_OFF		0x0
+/* EL3 firmware matches this fixed physical base. */
+#define EXYNOS7420_UFS_FMP		0x15572000
+
 #define CNTR_DIV_VAL 40
 
 static void exynos_ufs_auto_ctrl_hcc(struct exynos_ufs *ufs, bool en);
@@ -841,24 +855,51 @@ static void exynos_ufs_establish_connt(struct exynos_ufs *ufs)
 	ufshcd_dme_set(hba, UIC_ARG_MIB(T_CONNECTIONSTATE), CPORT_CONNECTED);
 }
 
-static void exynos_ufs_config_smu(struct exynos_ufs *ufs)
+static int exynos_ufs_config_smu(struct exynos_ufs *ufs)
 {
 	u32 reg, val;
+	int ret = 0;
 
 	if (ufs->opts & EXYNOS_UFS_OPT_UFSPR_SECURE)
-		return;
+		return 0;
 
 	exynos_ufs_disable_auto_ctrl_hcc_save(ufs, &val);
 
-	/* make encryption disabled by default */
-	reg = ufsp_readl(ufs, UFSPRSECURITY);
-	ufsp_writel(ufs, reg | NSSMU, UFSPRSECURITY);
-	ufsp_writel(ufs, 0x0, UFSPSBEGIN0);
-	ufsp_writel(ufs, 0xffffffff, UFSPSEND0);
-	ufsp_writel(ufs, 0xff, UFSPSLUN0);
-	ufsp_writel(ufs, 0xf1, UFSPSCTRL0);
+	if (ufs->opts & EXYNOS_UFS_OPT_UFSPR_SMC_BYPASS) {
+		struct arm_smccc_res res;
+
+		arm_smccc_smc(EXYNOS7420_SMC_FMP, EXYNOS7420_FMP_SECURITY,
+			      EXYNOS7420_UFS_FMP, EXYNOS7420_FMP_DESC_OFF,
+			      0, 0, 0, 0, &res);
+		if (res.a0) {
+			dev_err(ufs->hba->dev,
+				"FMP security SMC failed: %#lx\n", res.a0);
+			ret = -EIO;
+			goto out_restore;
+		}
+
+		arm_smccc_smc(EXYNOS7420_SMC_SMU, EXYNOS7420_FMP_SMU_INIT,
+			      EXYNOS7420_FMP_SMU_OFF, 0,
+			      0, 0, 0, 0, &res);
+		if (res.a0) {
+			dev_err(ufs->hba->dev,
+				"SMU init SMC failed: %#lx\n", res.a0);
+			ret = -EIO;
+		}
+	} else {
+		/* make encryption disabled by default */
+		reg = ufsp_readl(ufs, UFSPRSECURITY);
+		ufsp_writel(ufs, reg | NSSMU, UFSPRSECURITY);
+		ufsp_writel(ufs, 0x0, UFSPSBEGIN0);
+		ufsp_writel(ufs, 0xffffffff, UFSPSEND0);
+		ufsp_writel(ufs, 0xff, UFSPSLUN0);
+		ufsp_writel(ufs, 0xf1, UFSPSCTRL0);
+	}
 
+out_restore:
 	exynos_ufs_auto_ctrl_hcc_restore(ufs, &val);
+
+	return ret;
 }
 
 static void exynos_ufs_config_sync_pattern_mask(struct exynos_ufs *ufs,
@@ -1592,7 +1633,9 @@ static int exynos_ufs_init(struct ufs_hba *hba)
 		goto out;
 	exynos_ufs_specify_phy_time_attr(ufs);
 
-	exynos_ufs_config_smu(ufs);
+	ret = exynos_ufs_config_smu(ufs);
+	if (ret)
+		goto out;
 
 	hba->host->dma_alignment = DATA_UNIT_SIZE - 1;
 	return 0;
@@ -1831,11 +1874,23 @@ static int exynos_ufs_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 static int exynos_ufs_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
+	bool powered_on = false;
+	int ret;
 
-	if (!ufshcd_is_link_active(hba))
-		phy_power_on(ufs->phy);
+	if (!ufshcd_is_link_active(hba)) {
+		ret = phy_power_on(ufs->phy);
+		if (ret)
+			return ret;
+		powered_on = true;
+	}
+
+	ret = exynos_ufs_config_smu(ufs);
+	if (ret) {
+		if (powered_on)
+			phy_power_off(ufs->phy);
+		return ret;
+	}
 
-	exynos_ufs_config_smu(ufs);
 	exynos_ufs_fmp_resume(hba);
 	return 0;
 }
@@ -2225,6 +2280,27 @@ static const struct exynos_ufs_drv_data exynos_ufs_drvs = {
 	.post_pwr_change	= exynos7_ufs_post_pwr_change,
 };
 
+static const struct exynos_ufs_drv_data exynos7420_ufs_drvs = {
+	.uic_attr		= &exynos7_uic_attr,
+	.quirks			= UFSHCD_QUIRK_PRDT_BYTE_GRAN |
+				  UFSHCI_QUIRK_BROKEN_REQ_LIST_CLR |
+				  UFSHCI_QUIRK_BROKEN_HCE |
+				  UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR |
+				  UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR |
+				  UFSHCI_QUIRK_SKIP_MANUAL_WB_FLUSH_CTRL |
+				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
+	.opts			= EXYNOS_UFS_OPT_HAS_APB_CLK_CTRL |
+				  EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
+				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
+				  EXYNOS_UFS_OPT_SKIP_CONNECTION_ESTAB |
+				  EXYNOS_UFS_OPT_USE_SW_HIBERN8_TIMER |
+				  EXYNOS_UFS_OPT_UFSPR_SMC_BYPASS,
+	.pre_link		= exynos7_ufs_pre_link,
+	.post_link		= exynos7_ufs_post_link,
+	.pre_pwr_change		= exynos7_ufs_pre_pwr_change,
+	.post_pwr_change	= exynos7_ufs_post_pwr_change,
+};
+
 static struct exynos_ufs_uic_attr gs101_uic_attr = {
 	.tx_trailingclks		= 0xff,
 	.pa_dbg_opt_suite1_val		= 0x90913C1C,
@@ -2316,6 +2392,8 @@ static const struct of_device_id exynos_ufs_of_match[] = {
 	  .data	      = &gs101_ufs_drvs },
 	{ .compatible = "samsung,exynos7-ufs",
 	  .data	      = &exynos_ufs_drvs },
+	{ .compatible = "samsung,exynos7420-ufs",
+	  .data	      = &exynos7420_ufs_drvs },
 	{ .compatible = "samsung,exynosautov9-ufs",
 	  .data	      = &exynosauto_ufs_drvs },
 	{ .compatible = "samsung,exynosautov9-ufs-vh",
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e47..c060d43 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -245,6 +245,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR	BIT(5)
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
+#define EXYNOS_UFS_OPT_UFSPR_SMC_BYPASS		BIT(8)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.98.0


