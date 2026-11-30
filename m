Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=h1X6P3im0xNUS1YAYmI9oV5BN6sl4DQNrcMhUA4dmEKhR9uC7KqJTbthlUncZEOj15+e
	 cdG14F8gE36THWNL1EYrvBTNLoAh7bhMJnwFEO0Onaj/62OkIrfRa6fXeWOLwsXmsPAES
	 LwFsTpA+F+1LoDICK0fhDkuVeMgUMS495jhaW80ZNUP9KjAA6xKVudfKPy1tEERLoEdDB
	 N002cuE9M1YZgxTL8y/VeZMAw/S2pzjBwn8hhq7iRJIR8e4TLPT+NEQcwOjjPOzmJd27+
	 D+LHLf25UEsd9XGzZxk0SKc7dSpTJ889PPVkGDlaz3rRoSCuRlxNracFMozJmALFOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=wMHLv9R8Aa1hq48OMqfjJKoHdD3zHbWzZVIVYKLwL7TZs8H40vpPhQhR3gX8VnB/VXeB
	 g2bMlSaSc/W1V4q/4eClq1wRDPR/2Z96KJZEfwBpsOraAoJLQxWWbEEtxNNMVuLftpKeD
	 aTFSTay4i2RTXCKZPtv6L3TL7cfWzxke1HOAa9m7DT1uxVsr/1HbT0mwNbPnOrxvwJ2ry
	 dYAPtkwyVHyoxsCxHdJoohaukhPlxHDIJy7v+qyL4dqciXgZ8KpCQg0jHjKqCag9DDsQq
	 IHj96HtXAiBnELoseyciri3g6JC62oVi1WEVSHWibO0k5OY2oyMTTRaNzYcTHXVgJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC7F606A68B
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC7F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72653395e9.0
        for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=iO7T90mir3qoeZQ5vT3y6BXLkpHY/Dcgb8LwY7Q7npVAaPky6zO8NVN7HeRmH7Clq3
         S/SbqM+rY1oA1BYno78uU+ly9Awi97yh/MryWmgDoRJO+J0HmHgXKvzabU63nWZ9Ag9p
         519DwaV2kcolV52wZ5UfcnElHm/3LD1094Ib7FqgWatJhHMqrP/rUxJDD2W4lz5/GhyE
         DG/FeDSs/+ZsgGjykOcaJnb5q+sp0r7ZNl09MpB1MHEY8JylFGw+qlGT0lQlM6YMTO1e
         9WszhaVjGCZCRfW4QD9xprU8gtzw4ygQK7z0VEOe1hzN5cCquuUU1RQ4g4IoSkG3KvN+
         4ycA==
X-Forwarded-Encrypted: i=1; AL+hErHLv3eY+tDru+aViTMRYFRi/96wPAlLFYVRn8BI93LDme1QrKaRkqkj9XvffqZT3H9pNfHKR5ZPqPNE@vger.kernel.org
X-Gm-Message-State: APuU4Z8h4tjtDl/zss+5Gje57p6KotIA3AP5AWtzMaLWMKbs1zOkH3aY
	VtkCOLe5yuKqbdO/T8KBT7zUH2sDB/it59zzof4WJI3WXr/Zv2HUpB13
X-Gm-Gg: AZFdTZekjqNoqjFS+oOajd+Nr+Z1iq8TKYigkXBpZZHaYVKoveuNp1POeX+N/4oGySH
	Q+WZmP4RHpEBHsm1IBzVRJRWgGkJOgAKP9xfhY3kMl/gKSwcKQiIgNtOWtbDMOplmsrHhzO7a8M
	96niUPxD6TkyHO0g0Az6flcJ29rntdvaROdbsilAFJ+V/XM77WzHOyKbl1f1b0DT4BqRm5ogPqY
	+oyzVorDcoTrBYvxwgmE3e4gRAAMDXxnqPpDevhDsm05njokFk/ruKYtSl++4POOaozDW1HOX2R
	Zau3pNM8q83CsXsSCx6cS1qc9uKi+QiZoBfUCyx8+jslmQIymgtsYvId4FBngMtDz2mSfaYqYAx
	8vQcJfZQlWkbkLaEHTMvvcjCpzhVhRi+I2PpRhc87FNFKw4KCBc8UITkeWbD/DHwHc98EMvV/w0
	uWfcs+mmMatx3FTAXd097VqZQFlRqT+fSonF49PngG4fS26/unZtNNE0HJ+8RsKfO+VEQIjAv50
	zebb3gxLmdKheDucSyLcHoEA1mjJnp3UR7iJlgzYmabYXnZgrlOibzBRbFGkNIWV36uJFisYhs6
	pOa/5upogg+Q3r29GAhfL+ieL7BIpeLczqpCzg==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

