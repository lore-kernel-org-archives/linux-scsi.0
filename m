Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046428;
	b=Np+n3A0+Jgs5cRVBy5jI10SM/b6gcPCveem/OGy7WmO7Fkpc9b9ST5CrrhA/LDrq76wB
	 nFld8+vumyayPPs7b9p0/4qPQp9RRIf4j0hhMjzqqD5P7QC17VEIDNNqjhmsmCMf67IKF
	 NsY76krUnpYNKyuYLFNHPMTmkPCeJxnkrMZaMtCTS4TJhG3uA20cBg9vtHv4+kXWHkr6g
	 0vmJ2oxMgWSHok5M0rYgahAaoPmHJtimF9cEqtwXL7NcDzBASg2SJyabbrDpTA2CYOAWx
	 nPVAQgPMDINfefRZvw2iaABYOdg7ScsVauvuCP0J8b0e+18/JJW6vu5fNV09nm4ID8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
	b=Ix3RybHsS30IlmrL9uXbPIkQYfVjcA7OHUQngL81vE6XrkCm2jh+mso4bOPk+Vz1XWFw
	 MBAqZQT15iUta5PIuDdtc9PGQ0Yng6oIdGQe7dsS6TIo1PiMfHBsVkNXREhF7sTGw1v2c
	 8KmTJaWQGjWPls49A+4y2G/cqKGLlJJnAAAgGdQWulREUb/YFUbdk854pdvMPeKzeZSqH
	 lmivXRfnDe1FBMe74X/03uuMu9FAlXvDlwgb3kbziUKUHPhBrkS4ZT0iA5dy1AsYFuqUA
	 cTyimrIAPmdHe1267weJCCziiMMvHEdrHvpxYz7RfdbKJRelCqloEOUG7KSYoM1hC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CDC606A331
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CDC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1862603366b.2
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=oZxu1jhQRjijKXbBrofObnKydb8cKo33xhZe5C2e8vtPOAP6/Kjwtwk/Btfz3BGJBI
         BtXG5tPISpJCvntQU7rRceEFhR8U4leLJMxUByIMTQ+pfXmY2Zb949PGdLMhFuF26H3+
         hUcDTHLhgKjhuNiqxqJo8z9evwu/FFvsdKVYd5Mn107XPZSZpACIlcrQwxp8trVg4Ei+
         SKzxJJ3aiv1t0cju35piJ/m8FmaCd8jzGSSBmKIhEbGVWaOB/8sI1vuZCfRaOs/zqO4A
         D2R8Al3A721DCnzRbZpTRmRspxM1cTu8oNd0zupiqDTKgcmWRajlpXLC6cklPgjqRhxY
         hjDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=eFYwV7oucYCT5aMDontaGT83k455zUJ5gvkaM+Xvyzh3Qr7/KrlK32gwU+v51zxYeQ
         rHpzKaPkPCBle5zxl5Db2zpqXac7Wpq4nvTz/ISHFRpwQxY9yfJmK8eaUSDvw/R0XQq7
         Ti8XCzCuAoJZAzYHaKi49sEZMbF9Q1hW1ggoDziffReDgqOiVBnsTBEcTCMBIqRrj8Jc
         lF6tIHwHM5yLp8lqQihSzZFf4XLSew1sSZFZAhyn+9zt1lJRJ1OKY56Fk6v3pVImK4r+
         H7ZhJPi5mia2zWjXcGTrDFce7zxJVJpPCeTDUe4YIRpI/+uHT8YLRA87cSLss5Qvz+5+
         Jf8g==
X-Forwarded-Encrypted: i=1; AL+hErH9oDYbUYvn9xXsPnokE4hmEnGmRu/oUgVLavfyQWS4nB9UKjPOhfBynMuvlzdRJiCHwomwFiJ7ddCv@vger.kernel.org
X-Gm-Message-State: APuU4Z9bhDeNSHa4AzfDnEssel9cLZAbDdajFw0TYtcQoG9VoX4HnhR8
	jBusvOIcESzR/SMvMV5cErFpB6a7y29cczUJWeGaWOkJ9/rPUXw+nsAW
X-Gm-Gg: AZFdTZeojJg+dnUEG482KOJAS29/hfeAMOGVytgSBLQnbnGbVZmXPTvAhKjVCQ6UYK+
	WTJwCtlhoZRWaaswW9rwCLo54jgjYnRZ1B8b3ANr7wxY1WdTmeyf7JQ1Z8sgYJjmAM5LZBE1R/v
	R90Un8LdhgBn+L36psubL1mHw8E6FX+i5iJXbKl/yrk100OmuWAMzWZg4piiq0lhDj+igdR3+b5
	TS8Jann3Q6gfwNiBI9t54xoQTtzMp9OFqeUg+YDf+L/hmiimqUB+9EzTMugwyGxckOXyqcSnVFq
	pmZc9WqQMfU0KDHQMtfeBBJEjCAKx/Gmsww16BpwFLRqqxl9gJezapLaqyd5gWlngDQk4x7gpgh
	Z1ReYUTTtXPyKuPIIfrd9AUBj3vn+hjJ+QpIxJySxzEgOexaFRnabWZXOa/oGu6ZdfZb3dkIgRt
	DhWIF8nF8B2Mm/ij2ym/czJdqJXBsSEjOHV/gmvGOnqM2udRgPTh5bjDjChHn9x6oDuwC765NgT
	C43QVV5KJI0rM/U5ciDKkOjw9mDPIoRHa0zTRmtUh14gceMeSTbvXhmhTa0EHUmA3BP5op04ZFS
	Gjo7Od2bwLd5DzQsDwuzA0Pk2a6P4OweXJeX5A==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0

