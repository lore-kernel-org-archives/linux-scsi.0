Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285661;
	b=BnUxHP5NXR8p2uuQJ7Fw4iqoJgt2L30gtzTyOFt0451BDYujGXuNFwYvHmc9/RdsaXL4
	 5ps4gUcQbxOa0vV9FkFDTPNQOsSEKP/2gxeejtbuE2rrwu6kwqjeTMrka8FaKJeSp/QXy
	 HFd/Z6kVK8LaWsXiNpBT0b6ppxOMOpIWD13oFf4Nd3Q6c1LySak4q+XGcOYJ28y0Ds/jg
	 2E0/SMOQUw7zSTHvLiXGRrfiQb2mUPQzsuCOqneYGRb119WPTKTOGsxXtMxg8GdECECr0
	 S7NLbQ6lIDxpXRurMJeaUTmDtYzLW87fH1NWOFCGhRJvsc9gkjt1Divj8YiCqMU8GSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sGM3euscoIzgug8Q4fcAQyMWTZFKQyAZ37X6CJtcsN0=;
	b=gaepRIq4dFYYD+BNU4XF2YXUOBgzymPz06u5Y35B2T3j+mwEI/ol/MpKRt3c8U13q29Q
	 rantdISyjnB2HEUlCIg/xCRMgPYnqJzTp25mLowumV6nLFs6VjJgqu9R/kBES4FRYBkBJ
	 aV74au+R14jmGF93sOx1xiehfHT33RayJbCjx4fDkE8mU3Vss7vYeMMj6e3B9FfVuQL1d
	 HFYlRc2fel9+kXeUQdq4vcGja+GaXhL+qLTGYHRt9IWmggC4IZE1a0RioGxV/4bqkQgBh
	 FSTDIOl2GSJcdOqWVhPb9ud/hV2J0+1nwccUa6IyYg4Y9IJ49uVba/+ysMQTUwPnMrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTYkUWn0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05D6606A32A;
	Sat, 26 Dec 2026 11:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTYkUWn0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285661;
	b=anBR7430xTAbIjVqCdg7IDrr1eupMX5tCX7Cbt2/EAPJ3cnqf4w/WSwyXc1DVR//m7Fd
	 o8jnm43S5EMoVq/raVux5C5taIjPahK8fVhBspVNudBrfEXHSb4sWgKKwbZ6LeoT9vwFe
	 eGLZb+RT1nQtbk4fxVZm9DRO7Ga0L7/vJvg0c0S4JELFV4x7FtBuu5/Zl14527oQBz3YL
	 YXGFxtUXGmz5wNSkx4hg5M27eC5q8PBbRpcHn87IwrdqxjwVcqq/bbnjVBbOqkJ6+jJ6V
	 4rCMWYAF6RxcBnG57hwEnWZ6+o/cRW98OuhfEpqP+nXxq4ny/O2G18INw9Uy4kKSQKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sGM3euscoIzgug8Q4fcAQyMWTZFKQyAZ37X6CJtcsN0=;
	b=rNGfixijDAaCAliKXsLjziOMi8UYs9aRMmwJmBSAhEKAiE8/iomuo2oyWGpnyS28VoPI
	 Rv+6iDEucKd5BL/LcI7ysVNXu8eYJC/t73ATbGjQ8ubmLprCKTKZi5TaKPUHLtcH72hDw
	 rzGQeA+3bWziudcaQ2n74dK13LPx5yX9j34xiXwtHNr+wGROwqkgMxPGz4SXCt9mMOzB/
	 FLtO5M7v+DLvLbJbt7NEagmaHmIrMAo5xpWFiDUccnFfYKNFfAzy192zPjn22ptZ7Ocyw
	 ioxEwNqifL3tpBOLi3XCup7qr4nLcOYPXobjQShZc4xrI1pkQAYWS36BFk77oUWn0/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1315B1F000DC;
	Sat, 26 Dec 2026 11:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285661;
	bh=sGM3euscoIzgug8Q4fcAQyMWTZFKQyAZ37X6CJtcsN0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WTYkUWn0eYCZPxzy/IQa9T2Wxb/q7bBicizY7n2ZmTvkoTG4bB+NMaoKpqP20GfNK
	 6WD+UDduO+NGpHixkAKAwibL3fXRM02dLRUkQyJLz1+jLRKTMVTM5qP34EbJmQWXuv
	 SB6tp/0W/Ke/SUs8xh6altaGpu/JZog75i6Mtokszs5mX8JFD0UpJnm4DWPDS2i/54
	 0fKMNREiIaFTzzl+zxsgNtfhtwcQhnxUijFWiD0yhedXfZGf8r/hJre0gClYtJCzlx
	 aEvENgzg/KNzveyq9czHtgqifoX/yHT/7g/oIeZKBZfAAD3tkJbfgRdlMO8G7U63Oo
	 dvnBG+d9AXl7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 93B8C57BE6;
	Sat, 26 Dec 2026 11:47:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:40 +0000
Subject: [PATCH] scsi: ufs: exynos: Access HCI registers only while
 core_clk is enabled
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
Message-Id: <20261226-scsi-ufs-exynos-clk-order-v1-1-9bb8213f1551@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0L67U1oqbRhK4aPPm61KlR7wWAIe
 7eKn5PMmbMywhyRWFetLOMrUkxjAX6omLuY8YwQfWEmatFyIVogRxHmQIDLe0wE7n6DlD1mQC6
 VboLRXnFW9o+MIS6/9qnfmWZ7RTd9g38j43Mup9OuMWsIwaVhiFNX1U5Yp1CpoI0s70ffetMoU
 0tdKKDyXloUkvXb9gF7A8FNyQAAAA==
X-Change-ID: 20261226-scsi-ufs-exynos-clk-order-e14783fa8d71
To: alim.akhtar@samsung.com, James.Bottomley@HansenPartnership.com, 
 peter.griffin@linaro.org, mkp@kernel.org
Cc: linux-kernel@vger.kernel.org, bvanassche@acm.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 stanleyjhu@google.com, beanhuo@micron.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285659; l=3342;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=8fEqYdyB7wChchyjrICxrgHmpWzcxG0tWPe84G9ZVR8=;
 b=vo6jv6dDbPUzCvCzKI8VBVG7rzVOlxtrMXXuTgL38rTO22OzXhJLUCqPfYhOhB3VE7o6ZCe4j
 /NLR9pB1POJAT1zTJEeU8UevdniwKEYAPyl8daOigbRYIeCPaj14aBg
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

ufshcd_setup_clocks() invokes ufshcd_vops_setup_clocks(..., PRE_CHANGE)
before enabling clocks on power-up and POST_CHANGE after disabling
clocks on power-down. exynos_ufs_setup_clocks() currently touches
vs_hci MMIO registers (HCI_CLKSTOP_CTRL 0xb0 and HCI_MISC 0xb4) during
on/PRE_CHANGE and !on/POST_CHANGE, i.e., while core_clk is gated off.

On platforms such as gs101 where the UFS clocks are marked
CLK_IS_CRITICAL, the unclocked accesses are masked. On Exynos7,
ACLK_UFS20_LINK and SCLK_UFSUNIPRO20_USER are real hardware gates, so
unclocked HCI MMIO can hang or fault. Peer drivers (ufs-mediatek and
ufs-qcom) and Samsung's universal7420 vendor driver all run HCI
register updates while the core clock is enabled.

Switch exynos_ufs_setup_clocks() to on/POST_CHANGE and !on/PRE_CHANGE,
update the direct call in exynos_ufs_pre_link() to POST_CHANGE, and
guard the callback with exynos_ufs_core_clk_enabled() so remove/error
cleanup after a failed resume from runtime suspend does not touch
unclocked HCI registers.

Fixes: 55f4b1f73631 ("scsi: ufs: ufs-exynos: Add UFS host support for Exynos SoCs")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
scsi: ufs: exynos: Access HCI registers only while core_clk is enabled
---
 drivers/ufs/host/ufs-exynos.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e014..56e81ae 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -1108,19 +1108,36 @@ static void exynos_ufs_config_intr(struct exynos_ufs *ufs, u32 errs, u8 index)
 	}
 }
 
+static bool exynos_ufs_core_clk_enabled(struct ufs_hba *hba)
+{
+	struct ufs_clk_info *clki;
+
+	list_for_each_entry(clki, &hba->clk_list_head, list) {
+		if (!strcmp(clki->name, "core_clk"))
+			return clki->enabled;
+	}
+
+	return false;
+}
+
 static int exynos_ufs_setup_clocks(struct ufs_hba *hba, bool on,
 				   enum ufs_notify_change_status status)
 {
 	struct exynos_ufs *ufs = ufshcd_get_variant(hba);
 
-	if (!ufs)
+	/*
+	 * Remove/error cleanup can call setup_clocks(false) after runtime
+	 * suspend already disabled core_clk.
+	 */
+	if (!ufs || !exynos_ufs_core_clk_enabled(hba))
 		return 0;
 
-	if (on && status == PRE_CHANGE) {
+	/* HCI registers are accessible only while core_clk is enabled. */
+	if (on && status == POST_CHANGE) {
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_disable_auto_ctrl_hcc(ufs);
 		exynos_ufs_ungate_clks(ufs);
-	} else if (!on && status == POST_CHANGE) {
+	} else if (!on && status == PRE_CHANGE) {
 		exynos_ufs_gate_clks(ufs);
 		if (ufs->opts & EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL)
 			exynos_ufs_enable_auto_ctrl_hcc(ufs);
@@ -1139,7 +1156,7 @@ static int exynos_ufs_pre_link(struct ufs_hba *hba)
 	exynos_ufs_config_intr(ufs, DFES_DEF_L4_ERRS, UNIPRO_L4);
 	exynos_ufs_set_unipro_pclk_div(ufs);
 
-	exynos_ufs_setup_clocks(hba, true, PRE_CHANGE);
+	exynos_ufs_setup_clocks(hba, true, POST_CHANGE);
 
 	/* unipro */
 	exynos_ufs_config_unipro(ufs);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-scsi-ufs-exynos-clk-order-e14783fa8d71

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


