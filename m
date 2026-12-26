Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273151;
	b=xJOuPqYsHS3YlRyOPLZGyodmtTHoeLi1l4jnqtlsVrnsOIMNRyTl7drnrhqUCrlgKpsP
	 xEilmBIWI48olgDChkQfM9xB73IQP+M72hWWWUDQLElzsFbuRJ54UGyN7a5i6vsarkVYY
	 jxv+T+627dlx5WCbJ7pvTY1BXc4q3Dilgl6FjsbjRwDLCobzARLglZQGXVkDy/nYVoumf
	 gO7PWD9T1XD9m+9Wpu+oTov8GEThHcPgVRF9T39Sk328jenhXpdmOMtb5KTUeT61mF6T3
	 vzUPo13DNTye5gWlwCJcrkBYEftxRC07Fgde28uEpXB4HLo93xsbbX/mUwY+fpL5R8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
	b=kN71R+xWLcvGgCOcEWdcFzPgeENA0WRAYnf534skVB5CNJLBSKLf7zAbneiTIdWp0Mn1
	 luayGANehRYUAO0GZk3rAVx5n6sxGAGiLfB7fgDVteDerzbkCoTnGpSfESF0tj6F96Xt7
	 en2Hy2FVGhlFHaMxduOrAFTzS5TQ1gRfeKGk1TZ6D5fGuwa/3I4J3FSQ6do6E+N+iXc3H
	 JQYLHfeIkYC1BbttHSG0LKkGXAZEQIjtNybKCkcutzUuUz5ITIS/DWA2uoAgIYgMSZBVZ
	 y1eYSBgGlTAEy+5T7LPlmyu7caYJNVdyNsNjzuPvnXnlB28d2luCGvnnYMKxQTEeOKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NIu1qnPA;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3947C606A322
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3947C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NIu1qnPA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4230908a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273150; x=1798877950; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=NIu1qnPA357Bnwm8NOTkHWa67mrzetJmlhZKxIvNzb0VKZjFlRNyp9hhhaOPLbWFc0
         Ok3NTricZHOspNxDAzyz97dy2jMi9uMAVdXLf1rXsSe3LE3nqtxTVjxaevfBdH3Hn25e
         wLE+qHIJGj+TKpPIX/oXlE0ZgpaJOIbUdxSz4cgM/U2YWvRXTpF+B9bfFJS6Zl1vMeOo
         zpMGrvMafDI7CK1Yh6jqFDyqhcvOnfaiLzDte+yxwGsUC1XjG6+oUCiJsn0XLJulHFx8
         lOPuTNm5SN4A0FS1ZH/Hgx75vplxHDSUozTgd6VGkXTH8skOTSNl/g85Dj4Z7UUvIK8x
         tYKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=dyX3XA/aoLBlyq0je5ECvf2V/zuiO38c2lekLHF9+24BktaXHa1DOsJ8r0aTe5pXpj
         xNpPJpVY6VlmYEr0nOBErKSf36M35k/N7Wiyqamp3g6ia4QuNThqgHA9GbfBMH+xhpj1
         erg0Vqx4rAFX546STwjJk8uTjg75VAxR4aACJVDprZxZWAWYYtlvCTPW93JQseuqMBum
         NnsyeBVQOVktNQy1L+CBKFKXu3ozGtxtSngzDegxlYFYCKkPU54FwsTV1GzsZ3CjVDg3
         MZo8x6qj/yW2HqkJE+4JybCte3ZLEz0uHb2Nyx+ibMWDjf0ygIcB3r3YkPMDCia2ENjd
         ewbA==
X-Forwarded-Encrypted: i=1; AL+hErGsNmVezYAzIRYT6zXXl9OSTLA7GTBn44vQdxZYxB7eFq4r840IXeHOvPzCQskuLBQ8TWPrAnDg/+jN@vger.kernel.org
X-Gm-Message-State: AB4q+uFWPS0Tc3cduY5I0T8eMQ4Xk0UhoUMM51NDccoFED3nzGUItP/b
	TnZvWzISfRzhka/L9OtvOz4SBcHoWg1W7cf3GIRBKPiyrf9b/w6nFGpNoH4yoGe4QW0=
X-Gm-Gg: AZFdTZeN++c+xtpIPz37xU47f6Y37dUTTSnDOUQiT1ufzvwbM5lJ3mIZFixCQsIRi4i
	WXzeFk0UVQLsVHeDwBUV6sVcXQ9N9M+3/SjE1K/Gejgo9NgAAlvN8/XowhdwWGYcUJe8tuqca6f
	rYYkaDQ3RX7YGWrsp1po91vdR5D1PRQloDzejn8leMdg5G0TctxJ3m7PGqnqrEOsbcEetSUct6J
	yGQIe0Wojbv/PDpSWG+QRexoODJ0buw1YXgpG33hMVUmWLcdUFrJCyy3nFkOSUkqoOaF1b/PjUi
	4q/UJf/U/319OxSGuSRwkkcD+D2xC28+qaldYC/YYHBYgQF43enYwhcgwW40HwuSnby01oBxo0d
	P1a+JjLbIycy7i/nnOHsu6mh5PobfWSUwTjiPkw0xHfabS6XMmrzjkXefAlSAZL+aElcCzuANxx
	1pdlVP6LSRMtSP5h2c1xpBq8C+K0bVCdU+hTfpjuTEMXMn9QAxFLLyMKnAP8pJnTQ4B7TOE+CSs
	ns3WaPPwTk8C+5ZQrEAaY5xvtPiS0Ndn+P1tPCXz9l59MxBHJBYes6nA5y0YtwdIRn9aKk3l0QR
	9pWKxc0Tfu75khSI/+p3DL9pamJ3NXelUJU/jocQJbi/tprxgFZVIZizKtpNxA+5Khn2lXy/cF2
	0YoQuN/M3CrPkUHkINIcsyrgt0exNGreZhykvpP7J
X-Received: by 2002:a05:6402:1d49:b0:6d2:5ae6:fad2 with SMTP id 4fb4d7f45d1cf-6d300745bd1mr6848786a12.35.1798273149240;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Sat, 26 Dec 2026 08:18:58 +0000
Message-Id: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAHN4L2sC/02OSwqDMBBArxJm3UB+GutViot8Jm2gapuolIp3b
 zCbbgbewLx5O2RMETP0ZIeEW8xxngrwCwH3MNMdafSFQTDR8jKofZovJrqGTJ0I0knJuJcCysE
 rYYifU3YbKid8r8W51CVYk5G6eRzj0hOthHWNDdxx4ZUzXetRetWE4lRad1xK4X2j4L+lJ7VES
 GpVrZgT0vMvvaqgGGrPWdD9xmE4jh/uU54s4QAAAA==
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2

Add DT bindings, UFS core quirks and MCQ helpers, and a DesignWare UFS
glue driver for the UFS 4.0 host controller on Google Tensor G5 (Laguna
/ Pixel 10 family).

Overview:
- Patches 1-2: extend ufs-common.yaml for per-queue interrupts and add
  the google,lga-ufs binding.
- Patch 3: fix UFSHCD_QUIRK_MCQ_BROKEN_INTR to also mask IAGES on the
  main interrupt line.
- Patches 4-9: export MCQ IAG helpers, widen hba->quirks to 64 bits, add
  quirks for IID=1, AH8/DME serialization, and AH8/SQ-abort, and add an
  mcq_set_irq_state() variant op for host-managed MCQ IRQ teardown.
- Patch 10: export and parameterize ufshcd_dwc_connection_setup().
- Patches 11-15: add the ufs-dwc-google glue driver, Auto-Hibern8,
  runtime PM, 16 per-queue wired MCQ IAG interrupts, and AH8 controller
  power gating (with M-PHY power gating left disabled).

The companion arm64 DTS patches (lga.dtsi and lga-pixel-common.dtsi) are
split into a separate series because they depend on unsubmitted Tensor
G5 platform patches (power domains, clocks, interrupt aggregators,
pinctrl, and PMIC).

Prerequisites:
- "scsi: ufs: core: fix four concurrency, clock, and MCQ abort bugs"
  https://patch.msgid.link/20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org
  (change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1). This series
  is stacked on it to avoid merge conflicts in
  ufshcd_dispatch_uic_cmd() and ufshcd_mcq_sqe_search() and because
  Patch 6 (UFSHCD_QUIRK_SET_IID_TO_ONE) builds on and functionally
  needs Patch 4 (lrbp->iid in REG_SQCTI) on the abort path.

Testing:
- Boot-tested on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer) with the
  companion DTS patches.
- Verified with checkpatch.pl --strict, W=1 builds, C=2 sparse, and
  dt_binding_check.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (15):
      scsi: ufs: dt-bindings: allow multiple interrupts
      scsi: ufs: dt-bindings: add google,lga-ufs
      scsi: ufs: core: mask MCQ IAG interrupt with quirk
      scsi: ufs: core: export MCQ IAG register helpers
      scsi: ufs: core: allow more host quirks
      scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
      scsi: ufs: core: add mcq_set_irq_state variant op
      scsi: ufs: dwc: export CPort connection setup
      scsi: ufs: dwc-google: add Tensor G5 glue driver
      scsi: ufs: dwc-google: enable Auto-Hibern8
      scsi: ufs: dwc-google: enable runtime PM
      scsi: ufs: dwc-google: enable per-queue MCQ IRQs
      scsi: ufs: dwc-google: enable AH8 controller power gating

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml   |   3 +
 .../devicetree/bindings/ufs/cdns,ufshc.yaml        |   3 +
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 ++++
 .../devicetree/bindings/ufs/hisilicon,ufs.yaml     |   3 +
 .../devicetree/bindings/ufs/mediatek,ufs.yaml      |   3 +
 .../devicetree/bindings/ufs/qcom,ufs-common.yaml   |   3 +
 .../devicetree/bindings/ufs/renesas,ufs.yaml       |   3 +
 .../bindings/ufs/rockchip,rk3576-ufshc.yaml        |   3 +
 .../bindings/ufs/samsung,exynos-ufs.yaml           |   3 +
 .../devicetree/bindings/ufs/snps,tc-dwc-g210.yaml  |   3 +
 .../devicetree/bindings/ufs/sprd,ums9620-ufs.yaml  |   3 +
 .../devicetree/bindings/ufs/ufs-common.yaml        |   6 +-
 MAINTAINERS                                        |   2 +
 drivers/ufs/core/ufs-mcq.c                         |  83 +-
 drivers/ufs/core/ufshcd-priv.h                     |  14 +-
 drivers/ufs/core/ufshcd.c                          |  94 ++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-dwc-google.c                  | 916 +++++++++++++++++++++
 drivers/ufs/host/ufs-exynos.h                      |   2 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |  54 +-
 drivers/ufs/host/ufshcd-dwc.h                      |   1 +
 drivers/ufs/host/ufshci-dwc.h                      |   5 +
 include/ufs/ufshcd.h                               | 112 ++-
 include/ufs/ufshci.h                               |   6 +
 26 files changed, 1434 insertions(+), 87 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-blazer-ufs-c2f3c3301d32
prerequisite-change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1
prerequisite-patch-id: ef6fe4753d1b2fa3504d1ff5e25497b131c89987
prerequisite-patch-id: cad50be1b524e5b6f5c3c198529da03e76d0522d
prerequisite-patch-id: 40da0557ad83802621a48b9ecf683f6129df452a
prerequisite-patch-id: 4e0db8b7d6acbc9c9d50cb3682d2b226f3c23657

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

