Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046424;
	b=cg1QG8xmS7uP9CwfLxTKDFfZCJ3akdl26YQrEG82+RIW4jnIjx8fBWeAy4Ah3CIWr0Qf
	 +hUmZfBChd93L+Z9wPF0jaEf8DABsR2Eo1toKMdyDOnOwPNid6lXYAO83oMNUIXbczPz/
	 ePnXHZIVUeAgl+hB5exT/1En5aCYWXKqoQ1yUNgC/Emf0fOgt/Kni9YyRbvMlWZqsSTbS
	 SAcGlhxrfJizDkMItRs0QvZG9ENH2d2XQbefCYilJe4NOf82aUiPAmnHmuGNH7xCaxWLf
	 CBKt03HpYXLoJe9rreJ0nw3er/aHEgwrsY+OPAkRhuBtNYju1jzcB6AqdgKYyYsLfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
	b=HEvEsPVW1Ur9XfI/sQdYGCRveeO2aBpEsGnBfbUhmKXz2Fm24C6vzGUMtVbq5NW8G22h
	 PBEN3qKHx9Lcd5V0bB0e8xMYT5IRQS2sL7eUoPaJpaKjRhPymF3Wu8NX2e/WpZCQUArBl
	 GT3v+k1ziFM0t18ubMf9+foI0XZPCY6Dfv/rAHV2aoLa1yRXeUDRXs02LgRdEJbpLhecb
	 E5owI+QLgS5E8VsP9TlozDss2f74708iyaj8msjrGX4WyqKqN/hDfFx5CUxFlYPi4T7rX
	 ShL4TXHC4sJ9NPlU4CSrGTsKSGkrgHrxTwTY3XBzjteoxHpVAyzWhznlwbPTICGld7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAF1606A32F
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so9125713f8f.2
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=xMb4Y66xLaPkuKCKhkoUZbAZe5Cs6Ij+lVYSIyPeQ8/Y9GZaf8k/1lLC7BVbal/xbk
         fIp+cdtsgdQzF+82Jhern2dNVEudap6WUxbYqRvS8karjE8TCWcajg7BCY8svmM+Oqyv
         F5MWi/2r3BhmMSZM71HcXmxrnT62H2qtp2SlpB0s6W6QqbgDb+cH+wGi65UEGNS7miA3
         Xi4j3nxuJ3j9gGCBfbp7c/W5o6KAyHm82Zh8h6fo1lQB+OUp/m0yMth/5aKRQrDFYcsA
         vvDyYYMWZv/LfkTox5FiF5zr4G+PPlYGoLFKBdRlN5DXDF2DKfQJx5PzoqxVe7zowA5Y
         1Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=0dJ/EUHfqw/U39VGGPOnIsbrcfwXmaOU68YEhUrFM7UDF26lMxl2JyB/5moEe2fepz
         a0jfrNOSbe0SUwn1tSRDWi16DIkxHyDy46ICfvi09ntl7ZQooMx6v8AQzHQPpLNISMbB
         FlDoNXmtODVBMhKUU8dKqUyddU1eVrdV6K49vqzvyq0XlhRg/crKLcNKDFmK7yivtxuc
         4hB2k4yOtrx4nAk1PIuoeUhZ9h/DLE6s3LjkfOBwS2Fp1bjlFEA3ZkDXLTsr/ckD/OQF
         jR4w5LLefyZhjuWJUgC2f1FilKFXX37yVCpQP0ecaollozHjtkzUR4rOSHRiRShtAS6h
         OVPQ==
X-Forwarded-Encrypted: i=1; AL+hErHa3Q36cAdVCMQ3i0u35xvRXTSvKmisGW/+r8BU71+kTrptSJWHuA6J4LoUJbbpn5gzApfw7QFvvm9K@vger.kernel.org
X-Gm-Message-State: APuU4Z/k6cUejJf4c0xLAAxja6J1EwYfiC1TblbJXVnhxLSLyZm9z8Cd
	Zt+pWmqUAu/o0afgFVEx+k209bTTTn/TCwyOOOfLQUjBV/8AlE0SVRGA
X-Gm-Gg: AZFdTZdHcozNcfdALWB86/Q3dUrFABRw+xTTcQO2SgBf2Ee/9bZ/QMn+bIlFhyYu5pT
	bSV8x1iiOVuqurm7uPleMRMV2KHzoaOohU+UmFoQEOfXXI2FCsy8RWQGJclUCergCajnNCYViI4
	8uOIrcz0ekzKUZdt5n7dQLubX55uehFnaYnagH1TqW2deb4KyOkGCpdHNlhfJDFk4Hqygbj5HBJ
	u999PjFGlLoBJBWagXi6y0I2YZlxDMJW44cmz4ZFhtNUPxcAqMxkZiyE1jYEoUwls/4So+hRHBv
	i/TzN467Jc9SjvOEnXaRql4dJbxphnckciqlo0cIthj20YfmicpXtl6NOGA4pvsIZFQPonxMdW7
	i4AqceYA0vEGCD6HPgVfMx9xImxM+ElMSLPjLrIfOqhmEQGYldbYdxF3BHIaA6BF4ief8MlrKHJ
	MyFOtrmlwMKdN/CaakmKOaSwt9IRGAjJf53UECtz2H/J80/ajI6azKmJfVho+pWnuYCt7Y0i+bV
	Fa4+3rLAVHOocidKWx+v3mTPzACRRXQOlSd6h3yynRjxKUUw5MlKHfG669RQXWFQqok4pQN1ytr
	SCCWQvQu2GsGVZNNY4oGowranOjpUpk8D9/t7w==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..3817a52faba3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

