Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607325;
	b=tEZ48fNNEA1Yie63iq+qTJvmI+p1sry7Df1mif2IlmoyE8/5jwSTfRJIHsx7By3kiQjf
	 yC+wP+4+/MY1wD7enlTOMUxeSf1NAwBV9Wwi++mbFMFQQx1VFp52VrBKm9zXGrt4vIERg
	 ES7O89VxkZNqfgE+wTJEYuQopxZSKlXNYRgplz47Q+zLnLztF5PnofAgQwxAR463Dm0Q8
	 lwVdWszo4kF3EfUEvMtboOWbrc2IQmsOC5JUZvcSDEwCTL9kk8Y+brfPlEoRSveBzocCr
	 KRl8q9U5+amqZBNPWVwZhIz8710H+M4OOeHptFqYyQz9wasmPd+XKECaPAAsAjbzGiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607325;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0gfjVEg/QlpRixh+AgwN4CrdNGihIuAnL+vNKz9q7mc=;
	b=RERdNicHUEESmSlW3nUhMSvxQq8tMe4zofejqe+MeKwlBQV3jpUneJGWZC4m2w7K70SC
	 +NiwVpG5wrmiu+q1CSyeMoZ4W4X2cobxqjM443o6s/8kRcquhXUqI1ieze0u1FrnhmByg
	 aRQkIK09WxDx70gpgGJRMw/Ok23cjjyk5gukqUxQWZLJaOLSLhEVd1T0ByYkqT6KtM+H/
	 fk8qD7Gele9ZlUeVrLwJENpyVwkRPQT1vATSTlXfreRVQBe6Q3C3ZQC9lvupmFNaqwJxp
	 +2+6Untb8jKzkZuyWsj/SP9D3psUl/q3IKpoSGI6Ox/T+pmDGt5+7iudtSneWObMYrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dj0DakaU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF33606A332;
	Fri, 18 Dec 2026 15:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dj0DakaU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607325;
	b=Y57Gi0Y04sbzBa9bw+iOHZdRKw4tkiE8TpL8ejdgDg/T2mCJDr/uDkSdFfbUvrTHYKb2
	 Lc42hzvgrTf7bYvktKGG2k/F2HWLOwXiT0tcCwK75J/uKDr8VhrmHdyZqDX04Dy/zkYWr
	 4bQy/6/SXTaEsjLidu9Qsjo1OkrH7Dfwhzg0+d0uK1ds9xOCva0pqPoAbTx1Yav2zDkPV
	 jFSe8gIL5zygcO+zI8+Bedr9CQSIx08uH6Vf++cVVQlhOtFgz7k9X8WSvaseB3/OfelOt
	 3ECKCX1zr5vv9qFZhhV9hQziIcScE/pdrJEs+LBwvOaQ/jnG68cLzsV19Ew+d10LEuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607325;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0gfjVEg/QlpRixh+AgwN4CrdNGihIuAnL+vNKz9q7mc=;
	b=I5zhr50xn6OmT9ZhH827Fnod58/hfNoKtx/6thJjg74mHlst6fwvS/X5IMmCEvp7+5LI
	 i0OMKhbTT3QGHhCMZdZ/GYbP0a35syYWm2eKv7nGYQCWNZJ90XLo2jdV/8aDdO6NH5JC8
	 vfIePQysYTSq802+y7b+Hs5mKcvQuKibnVOAg7MNN5z/n4FQ9pEAhiRPT7F+9euekhvN2
	 VWlA7LsoVHf+iAfJeEiAJQFhSUwxwTf4NCe0o6nIniBVL4RQuO1I08gZYMn6eGEBi/6cg
	 U7hGZW6Wp7nJp2bGh4fqcGEiKJSJf6CvChxlQGsyEGOmIwxZXrFsjooVDhexzR5FOMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F2041F000E4;
	Fri, 18 Dec 2026 15:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607325;
	bh=0gfjVEg/QlpRixh+AgwN4CrdNGihIuAnL+vNKz9q7mc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dj0DakaUiyCqLOQ7UoFlJ1RAwCZhvGEks0m+x5eCbz1a35cb4DZmkYJsXuRX3vDgw
	 cQYaCgrjeujbyjCLYDyd5siIVjSIorIqqGOX6mpbEYITxAqIWXfMRYy7+Y6Kjw252W
	 MWTT8FdnzykW/9J8ycbJh4ZDLcGlOvkb4tKvG09YHYK1dCcIl0o8fGd3I8xvlWlGsp
	 5YPKook9H0kN3X5bFpK1vichtQuDvs3oVb0vchnFyHlJxSwriVQ4cuEG470bbRRM4S
	 1e7mKJUIFYUBwND3lTAV0z2sQvlkem+OPXXQm5Ws28s8l++MHZpJLeI3ZZ4i1zbkbw
	 9dDchS8xnjDxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C18955373;
	Fri, 18 Dec 2026 15:22:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:22:03 +0000
Subject: [PATCH] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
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
Message-Id: <20261218-ufshcd-clk-rollback-enabled-v1-1-ab2166632ab6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAwA0F8ZORtYy3Dir4iHJs1cXOmk2UQY+
 /dVPb7L28CkqBhcmw2KvNV0zhXu1ACPIT8ENVaDb/3ZeXfBdbCRI3KasMwpUeAJJQdKEjF2nrh
 n6VuKUIdXkUE/v/12/9tWegov3xL2/QBnkjzpfwAAAA==
X-Change-ID: 20261218-ufshcd-clk-rollback-enabled-d42bc7ce70bd
To: mkp@kernel.org, James.Bottomley@HansenPartnership.com
Cc: stanleyjhu@google.com, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, beanhuo@micron.com, bvanassche@acm.org, 
 alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607322; l=1515;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=msUsRRBOFjNZq1FuPaRJwuHgjLByUtIPKXhyPL8CFWw=;
 b=GbycPu+HaDYhO2iXReaFhhl1AShncWPdurXI8KH51802lrRLbZwimTdxbMaXp35mvFyV3cuuC
 ZfuV96Wtd5IA6OJ8/eNFDZgfnj330MfusozAjbad4csmfKQZPmHZ540
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

In ufshcd_setup_clocks(), if clk_prepare_enable() fails partway through
the clock list, the error path disables and unprepares all previously
enabled clocks but leaves clki->enabled set to true.

As a result, subsequent clock disable calls will disable those clocks a
second time, causing clock enable count underflow warnings, while
subsequent enable calls will skip re-enabling them.

Clear clki->enabled after calling clk_disable_unprepare() in the rollback
loop.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
scsi: ufs: core: Clear clki->enabled on clock enable rollback
---
 drivers/ufs/core/ufshcd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c9b2eef..bc24451 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -9955,8 +9955,10 @@ static int ufshcd_setup_clocks(struct ufs_hba *hba, bool on)
 out:
 	if (ret) {
 		list_for_each_entry(clki, head, list) {
-			if (!IS_ERR_OR_NULL(clki->clk) && clki->enabled)
+			if (!IS_ERR_OR_NULL(clki->clk) && clki->enabled) {
 				clk_disable_unprepare(clki->clk);
+				clki->enabled = false;
+			}
 		}
 	} else if (!ret && on && hba->clk_gating.is_initialized) {
 		scoped_guard(spinlock_irqsave, &hba->clk_gating.lock)

---
base-commit: e6507b9e08e144a447e505d68e65688e62ea1595
change-id: 20261218-ufshcd-clk-rollback-enabled-d42bc7ce70bd

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


