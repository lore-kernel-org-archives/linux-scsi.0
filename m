Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273155;
	b=o/fYWX/Z8J9jWAMeDxiHeyeh8yWlHduaNR5W+WXWqxrPqMoxUOgIYjDVK6N8UFabdsYZ
	 1H/f8H3rQUDPA4tbgzadm5jFoMfqVAAJYrbsjoh/ckI0aB5YYPQcZpPaTkRdehT2rYhx1
	 Vq/8+b7YJrsF5DmanZU19F+Rr06H+Y1LpD/XGz+Iwh+juB7/0WTMCrvJSPTG/vFvMfBie
	 bZIteeFKcOckuayIpFaCe/aZxduI1+aTeLDzjp1W2X6oQoWllsg1mEfngpcGRIy9WKEea
	 P2buNpnjaPy2TV50LmJxVIq3d8XBAMJbYomYC+tR1GiQMEw5OlGvssw5RcER9pqkcVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
	b=mKP4btJB5B2+R9wOZsCOq7rXuRDyhj1ZXokZ8bEB9ot04iyKQW7ZL96dSGY57lHLYC2b
	 upO8KGfIaoShZGcmaH5nTolOSHi5PpOTkNMPrhlxML69GMoGHL9qXR6eQSd9mhyinvJtC
	 AI6BQBMt/lN3KT57p6S2zqPsOvcYPmrq6VURk/IiK9V8mwUi1j2Wog8VI5ofEVyW0+WHn
	 1hV8ixCfsY04Xdg8GuY2/ud98l8nzWVM3F3fYD3Xl7+55GLXnj2kSjIfMGp14RMog+5uT
	 QxuIjewNFLl/mEQGwGHlug6x9GbZ48xuKH4q+0nH6V3C23dTEurHIAAvMYlJeCz6hXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pQKjFLa9;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DC2606A333
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DC2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pQKjFLa9
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so4559482a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273153; x=1798877953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=pQKjFLa9/HHS3qe+LFEzNPSqdrhqV4LZnziOC679wu8qpmeQ0QfEseyFjyUWqPMxIW
         kjgs/keHOaTfT5T1rRFDnBJmINbOuNod3RYHDTMpKBknX0q8T87HapW7DnkBY1Tq//Dg
         ax2GPkIGsN9u1aFwiErCxCpH1QPaj3T1/7q4LUV1sStPoflkSm5sxFM8tCHg8unPl5d6
         z6UrSv9F4sKH4zIJpuaf5WqtG4MSpdICYg13qvHZoL0VCZSB0AsxHD6WpPPRk6WJV3f/
         bK7ktzKftsNZHrWOvQfQlfbdR4b5M7k50thCVkttLT5NcSVEba7j+nzymEP2R+of9EMB
         KZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273153; x=1798877953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=SwZUTiOxwjk4suzlkqs+rcTUkob33HNLwfiXRmS9Buq9TcQnTfSvnLZUh7+Y/TkJB5
         cMTRovSEY0wieu3xPEnBe09cvuRbbU2t5W4l7dBbpjjyGB3HIJ0kj2j/ljwpr8a3FlXA
         +xK8jkXvt2oElWJ6akBf8swkZupk+hn97mh00uKZHdrhCE1lrMr/krsPl+x3KqCR+Vkk
         UHarmT0sTRFXfqa77zkPfeKJzMJiqbQw6p+EKOTH7IOUHDCT2Gw7GFEaWlcBTePJWoF+
         q0W4vaR06Q8FaqqBrw8hrJFuF8xnJsMUkc7hrsBoGc/aBPYsj9HF3Yi5UZJOPesrRevT
         wyGw==
X-Forwarded-Encrypted: i=1; AL+hErEP5ipWhcwcvw1jBW4AeqZbKK5VODvR1hevJ2mMCfQxqA+fhyuLC3mhKZl7Mf+Abc0jLdVQ/5+1dgwf@vger.kernel.org
X-Gm-Message-State: AB4q+uFNgOzu6EsxGrDEEKJfTXjehz1UbMw0Ep+iTCzQfcuoKEeEC5Fj
	4vUW5QKEr+Ka48dURN8ePGkWoR0kAD/9sAONevDbVNbhsDWiSD+FoTBZgjq3KgZXnUvEy68igf3
	Uy8AOFgM=
X-Gm-Gg: AZFdTZc7YaddDfTB1H4vyznsDSOsiBm8osB4xEezs5HfaksmZSUuHtZvnMWt+GKeMQQ
	+QZoIxoNeN0ArdiyxLxQjWcwnQkSrLuvOSGHh3ws4iNVBQEpsaUFT20KsBgzL2oaz9rG25hmwbo
	/sjIjzkm9hyk5VyxuYsuQ07tD5R8Lc4oq92zLVq3C91zmMtvLyEQVI56bssbGwWMmqbWnPeI1FV
	FFrRLOw0bQ0KqkUhM9RzpllqbXyHH7V3R9uDo/AjSSp0MBehJ5ZlYtsWsABXxY1i7DPd6Ffqv5n
	j7tsIXUmQaF6mH+cTvgncjonxgznc70h2CXzPdEyKyK/lC92q3CwbfUQPABb0ROsrxPGYp/Dlem
	xpDdDEzH4c151j78swZ131UzzTBJH2Vmo0KNVtnBPoNe/TV0VnWnv8nSSyUWyBaqfacFTPZN7b5
	ufMVDfh2ATYe2DKPd/cKJq3DBKjSf2RKYfWY1dgYVKxaF27gutsb8mWV1RrfJjFUDsGfzpX70y3
	h3UuEhatiG7GBIpMu9huXouNYZpWBTkdZlHY5uL1TyLCwVwpgIv/FSN8WIEGZBDIvqawGwDbIfq
	fgdbnwEMUmAsZ119yvG/qwT6hCwCZ3QAlVJlgBxYDy5wrk0o96nBYycRT/RcWdnXA3W1wx1lKwF
	+TGbfsYtgKZNDIpqNW650gsEC5DWCFHlS1inUceg=
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr6266460a12.39.1798273153135;
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:00 +0000
Subject: [PATCH 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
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
Message-Id: <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add the devicetree binding schema for the Google Tensor G5 (Laguna)
Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
UFS 4.0 host controller integrated behind a Google wrapper.

As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
integrations of the DesignWare UFS IP, no generic Synopsys fallback
compatible is added.

The controller does not implement MSI-based ESI. Instead, it routes 16
dedicated interrupt lines directly from MCQ interrupt aggregation groups
0 through 15 to the GIC in addition to the main UFSHCI interrupt.

The Synopsys DesignWare M-PHY has no register block of its own: its
control bits live in the wrapper, its firmware SRAM is a separate
region, and its internal registers are only reachable through the host
controller's UniPro DME interface. Describe its reset, firmware SRAM,
and supplies directly in the host controller node rather than in a
separate PHY node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 182 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
new file mode 100644
index 000000000000..6cabc2f94c03
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
@@ -0,0 +1,181 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/google,lga-ufs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  The Google Tensor G5 (Laguna) UFS host controller is a Synopsys DesignWare
+  UFS 4.0 host controller integrated behind a Google wrapper whose control
+  registers are in the "top" register region. The integrated Synopsys
+  DesignWare M-PHY has its control bits in the "top" region, its firmware SRAM
+  in the "phy-sram" region, and its internal registers accessible only through
+  the host controller's UniPro DME interface.
+
+allOf:
+  - $ref: ufs-common.yaml
+
+properties:
+  compatible:
+    const: google,lga-ufs
+
+  reg:
+    items:
+      - description: UFSHCI registers including MCQ and inline crypto registers.
+      - description: Top wrapper control registers, including M-PHY control.
+      - description: M-PHY firmware SRAM.
+
+  reg-names:
+    items:
+      - const: hci
+      - const: top
+      - const: phy-sram
+
+  clocks:
+    items:
+      - description:
+          Reference clock output to the external UFS device, distinct from
+          the internal M-PHY reference clock.
+      - description: HSIO_S auxiliary clock.
+
+  clock-names:
+    items:
+      - const: ref
+      - const: aux
+
+  interrupts:
+    items:
+      - description: Main UFSHCI interrupt line.
+      - description: MCQ interrupt aggregation group 0 interrupt.
+      - description: MCQ interrupt aggregation group 1 interrupt.
+      - description: MCQ interrupt aggregation group 2 interrupt.
+      - description: MCQ interrupt aggregation group 3 interrupt.
+      - description: MCQ interrupt aggregation group 4 interrupt.
+      - description: MCQ interrupt aggregation group 5 interrupt.
+      - description: MCQ interrupt aggregation group 6 interrupt.
+      - description: MCQ interrupt aggregation group 7 interrupt.
+      - description: MCQ interrupt aggregation group 8 interrupt.
+      - description: MCQ interrupt aggregation group 9 interrupt.
+      - description: MCQ interrupt aggregation group 10 interrupt.
+      - description: MCQ interrupt aggregation group 11 interrupt.
+      - description: MCQ interrupt aggregation group 12 interrupt.
+      - description: MCQ interrupt aggregation group 13 interrupt.
+      - description: MCQ interrupt aggregation group 14 interrupt.
+      - description: MCQ interrupt aggregation group 15 interrupt.
+
+  interrupt-names:
+    items:
+      - const: hci
+      - const: mcq-iag0
+      - const: mcq-iag1
+      - const: mcq-iag2
+      - const: mcq-iag3
+      - const: mcq-iag4
+      - const: mcq-iag5
+      - const: mcq-iag6
+      - const: mcq-iag7
+      - const: mcq-iag8
+      - const: mcq-iag9
+      - const: mcq-iag10
+      - const: mcq-iag11
+      - const: mcq-iag12
+      - const: mcq-iag13
+      - const: mcq-iag14
+      - const: mcq-iag15
+
+  power-domains:
+    maxItems: 1
+
+  reset-gpios:
+    description: Device reset GPIO (active low).
+    maxItems: 1
+
+  resets:
+    items:
+      - description: M-PHY reset.
+
+  reset-names:
+    items:
+      - const: phy
+
+  vdd-mphy-supply:
+    description: M-PHY 0.75 V supply.
+
+  vddh-mphy-supply:
+    description: M-PHY 1.2 V supply.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - reset-gpios
+  - resets
+  - reset-names
+  - vdd-mphy-supply
+  - vddh-mphy-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        ufs@3c400000 {
+            compatible = "google,lga-ufs";
+            reg = <0x0 0x3c400000 0x0 0x10000>,
+                  <0x0 0x3c410000 0x0 0x10000>,
+                  <0x0 0x3c700000 0x0 0xa000>;
+            reg-names = "hci", "top", "phy-sram";
+            clocks = <&hsios_ufs_ref_clk>,
+                     <&hsios_ufs_aux_clk>;
+            clock-names = "ref", "aux";
+            interrupts-extended = <&hsios_multicast_aggr_6_intr 17>,
+                                  <&gic GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "hci",
+                              "mcq-iag0", "mcq-iag1", "mcq-iag2",
+                              "mcq-iag3", "mcq-iag4", "mcq-iag5",
+                              "mcq-iag6", "mcq-iag7", "mcq-iag8",
+                              "mcq-iag9", "mcq-iag10", "mcq-iag11",
+                              "mcq-iag12", "mcq-iag13", "mcq-iag14",
+                              "mcq-iag15";
+            pinctrl-0 = <&hsios_stby_ufs_refclk>;
+            pinctrl-names = "default";
+            power-domains = <&hsios_ufs_pd>;
+            reset-gpios = <&hsios_pinctrl 0 GPIO_ACTIVE_LOW>;
+            resets = <&hsios_ufs_phy_rst>;
+            reset-names = "phy";
+            vdd-mphy-supply = <&ldo_1s_reg>;
+            vddh-mphy-supply = <&ldo_24s_reg>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..9bc4a17418f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

