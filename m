Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285672;
	b=PpJsl+JcjXUnUghOCVU7J7+XFssC7qee/0GBi+rZFyu+vEE3qDH2Enka4cxvN6xw2iRT
	 /9vucGHRmd9ltBhNecyhwg9guM8435skZ7M26VqzgBtWcl/HK7eCoDtyDmtKYqUAflhOP
	 jVW/G/rrMs/T+LfsXLLoipb5zepKrhIt5VL2HFyOahQ9wghYziYtxSU4dgLF7Qu04CoeI
	 cOTP3rryFrLE4/0aHwExzg9Y5qdN09O55TGZ5au0o1VthET8XdcQhncJvwvS0uiVGzaSo
	 SrMKahBwGds47Ee2YXPBLDDE+0bv+PPQJ/mADEmn0IjS/xySRMbYQ0Gfq78pMly177A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8w0b6BnxWAEN/60JO7c4xU7Tg9GFz9bzD+dZmAPFoJk=;
	b=Wd+N9Q+igWK5vxEHLU3j31h2wZAwo+V7LjLkO5lZwbGyiAmNxMgTyLuuk2Rtm98FQ94Z
	 51pPC+Pnv9a7sHV4f5rlB4hzMTsu50HZV362EUrgmYcIZqOBreWPUCMjeBKjDpRNTPWg+
	 vBGo86+a3b0ntjRiYU9D1dsQlHKRVyNfbP/GWKr4eA2XAQzrHqfAirpF223CaxvbOWTFw
	 Mch+W/p02zsnX3gCafpLdxNEKYi7Uh/B8JLgSsO5NJZcE+2vgZk1857W6wbU8MupOgiTz
	 D45CcraFyBAn50jqi/6Z/iVZijTlSnZdxx1H8rNdCvFRnIVZyqaCl3OsUUM/1df4InA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGQTUquY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B308606A31F;
	Sat, 26 Dec 2026 11:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGQTUquY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285672;
	b=1EKmu4buIRBAxUso8ZeBgbW3JHmwx6zB+OQjdDMB6jZFuymFPk8AQ+nOuZnCSnCsfdfb
	 E0RKlVfmXdeVA50LeDqBRWWWP4+R4qDdK3BYpKCZqnxd8QVy3cwx/CXfa6WwKDoyw76oq
	 71Fl+DVAdxxejSS4fIwpzv0JHyD3hlw2Ieb0V8gjLQtYZMVm9bfwy8C0s8m5yVBEhEZ9N
	 u9XTADNNiYopKKOFCg3hMtpPnigl10rNstaX//tr61QPZXFoesoWhoMZhRH1zOBoLcFCb
	 dMg5dNDOOU37uoKI2gGnSseM61cO+Ev43rS3KP9tDds/ydMPso4jwT4qmAeJXuzuAew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8w0b6BnxWAEN/60JO7c4xU7Tg9GFz9bzD+dZmAPFoJk=;
	b=kxq69Bl4dVs881d2R6Z4iFtXB0HafFQKMR9aO18cmRZCW2IV3e4B3DwB9YF2/V7rz4CE
	 Rw7KrUZjQd/e8jwYWprdZbc4SZGWwSNVZINqQzXkjso2ffgtFsVT9WuIQl2Cx78dYKgWM
	 P3IQmaWfcz0UotEdvGAlutGHPK6KCwbiZtBUzgf2Y6TmEeerBXQjf9r3GpymeP9NfDYhz
	 kakVl5wF/ZvZpVkrJdnQFFRUdphUjeIv3NnICFHmzZaf+II3iG1XV9WRB/XRjbzvKUo1w
	 9x1v80I3eHYk6yR+WiysZEm4bZeF9tHRr2ECjBVVDpcxDESIlfqxa9YCUYXyYyxrd6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1E7A1F000DD;
	Sat, 26 Dec 2026 11:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285672;
	bh=8w0b6BnxWAEN/60JO7c4xU7Tg9GFz9bzD+dZmAPFoJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dGQTUquYhPHmsAIhDnhgfyGrRI/7cvHSUHA5bSRuu/jbaGXaCG3mkSEAdOXiKGI/P
	 3IgwnjuElRmwje0HU5IgR7xuYfyClpPoePSDWugYFDvB21oS0lBt9/0SEFb1w2fhG4
	 3N9/S7vHye75iGoL1MVEeezi6N3rX/Wy+1VQ5ijtbux3/+W3a5WZSiZC1loNzu44re
	 mpplgHACEJhdawyN1Ec5yjSrMr/XDAk8LC+zYA8XKaA1OXfswS1eR+8sicrSixwbWB
	 1ReX2bzKcg9khjyILTLeutclfgzHoBsCJjW9W8BDNmwiC1NXbbHaVLICB54EI+Tfg7
	 t1aVeJRxOJw7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7ED1057C11;
	Sat, 26 Dec 2026 11:47:51 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:51 +0000
Subject: [PATCH 1/2] dt-bindings: ufs: samsung,exynos-ufs: Add
 samsung,exynos7420-ufs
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
Message-Id: <20261226-scsi-ufs-exynos7420-v1-1-558d7df577f3@gmail.com>
References: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
In-Reply-To: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
To: krzk+dt@kernel.org, robh@kernel.org, 
 James.Bottomley@HansenPartnership.com, mkp@kernel.org, conor+dt@kernel.org, 
 peter.griffin@linaro.org, alim.akhtar@samsung.com
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, beanhuo@micron.com, 
 stanleyjhu@google.com, devicetree@vger.kernel.org, bvanassche@acm.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285670; l=1267;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=TLiRI9HxipgWVs4s5qBpK5HahosN4ZMzxYq/qbBbs/I=;
 b=7VgokHGpUyZoCBnUtBw2U1iI/JwEIPWAQ7rPFfRF9y4yQt+qu++pbKSSiXHidEUHD9bSUeKo+
 E4iONfEPM5kAXL+9q1NvYPw9TFlqzPL1S5tBE3rL9yBU5CkLYgEwY2t
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Add compatible string for the Samsung Exynos7420 UFS host controller.

On Exynos7420, the UFS protector (UFSP) register block is owned by
firmware and must be configured via Exynos SIP SMC calls rather than
direct non-secure MMIO accesses. Therefore, samsung,exynos7420-ufs is
added as a standalone compatible without a samsung,exynos7-ufs fallback
to prevent older kernels from accessing UFSP directly.

The existing clock (2 items: core_clk, sclk_unipro_main), reg-names,
and phy constraints already match Exynos7420.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
index 710ce49..e6994ba 100644
--- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
@@ -17,6 +17,7 @@ properties:
     enum:
       - google,gs101-ufs
       - samsung,exynos7-ufs
+      - samsung,exynos7420-ufs
       - samsung,exynosautov9-ufs
       - samsung,exynosautov9-ufs-vh
       - samsung,exynosautov920-ufs

-- 
2.98.0


