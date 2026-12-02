Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220455;
	b=U1Pvlv4O4udo/3jVhk/yRlHc01XuOKABmzY+AoW+0llMMyk+Jo8nU0adZrvRv14j2UuL
	 kqZEx4uVnTrwWEYnpO+U1qDzY7tXq7Nqje9qulSDX9gCGDEpL2WG5Kl9KMvllvI7hAG+A
	 WC96RxHU9T5K+Vq1RTbRq5q6R/yF/hoN0gdaoDe4j2TnpHwojwrY4i88go/K1u7EAKxXW
	 P99Cw6eZOz+xjhsfTvqjLSwhyqn87XdZS2sXp7nf0sc4zrved90SnxUkqWCLZ9YCK3O0F
	 1v9JsQ2PNfmx8DJn7fEL+y0vhrCRBV6HnAZOeHPImWT+R8aloIyWbOOHMjsAUMRysew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nXOQiWCvVlnVR0ycsPu/a+9CoMdruJcr7IoOQ5/H6Q=;
	b=mAKKbBZekjULHVe8xmEbb3aieVyjR7FQN6J9cBML1vf51odPC8pStqP6BxsCt8pWqHRY
	 EmjEWE87rIsDmyWcl3dfGORomVKN7KxAF9UkU70VUX7qrjtiexMbnSfz+5oQ3lJeZoorX
	 +xtIstqSDoTMmrBna0KMu49ocxghQnsdJw1d8b1+3rLkgdcroEJG7WBFN80xj2ux2q/1i
	 KLE22CE3IGKhnRfMIArEyfNMSiAmfMAiFEF86U8E1sa5uVQ3iVjIQRUJcjhkc68BZuYLc
	 lnnBQiq8YlUdTX3QiZr+UhVFW1w5rRZviXw7KqlgUX6XcGVtr2hOqebqMdELKn5IIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iPQvWpcs;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D856E606A322
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D856E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iPQvWpcs
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1349799e87.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796220453; x=1796825253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nXOQiWCvVlnVR0ycsPu/a+9CoMdruJcr7IoOQ5/H6Q=;
        b=iPQvWpcs6JQZZ6EsSXekvYiPlMFBjPRX8H9+63KtSUb3gnTZVgKokI8CuumDXHvOQD
         Y2+aWtSxMR74n6vK7ustW152BM9SO850Jv25Gw81TF2MA6YFpqDmsvBN4B56V0FumZA9
         JA8+QxKotQAOgV+o5AybUZZQ/DHfuVGDBZD4POn4aZ5q2vgIcDXSW+db2aVGFKb1rmUP
         HSetck+2mk+1b6Pb5A0C0C8RikdOCeNDQ//CXK6OJEuN+0kyiFWPsmOOkURPFuMb/zDd
         deUHDyBuMNAt8AWbiZdQwaGJBil1FMLYoI5OPXg50FmC6AtP3veR2vwif2szWu7JhuW6
         NJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220453; x=1796825253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nXOQiWCvVlnVR0ycsPu/a+9CoMdruJcr7IoOQ5/H6Q=;
        b=OtiL0holxtVI1CD+LyzgO6gSy7nZXiVvvcUPEitXQVkSrwlKmBsC8v5KqcIluSsgiV
         G3M2gcGIMIYoY5bnSXzk7yG4wqTw/jdWTZkcXvl4sX1QekbwnvaaHGl2+mtWQpDMw9Tn
         A/1R8MJymptVSpCR9EOwvzMt52wPOqPSHNCcyAAQAtKPTw3Qw1suOcgh8LxkS1HpoanN
         PEcYNbaP3iIfj99e2LWw4swKtNOpSuKARH5Niu0//wddOsPsESU291Xc/4drqcFANeA3
         FiqcoS2K6iju6HuG+Qx+EYsTV6DFkG8cuBwyBXOym1ni0e4udVq8XGq7dKQbciXW8/db
         R8iA==
X-Forwarded-Encrypted: i=1; AL+hErFfw2LPC1ab/bw0k2hNc0GV4dlkztbBL/Pv6ILSrYn2mjmuwK7jHw/bMK2r5KfdrIDDPZClgQWxkEEZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+umKGZPeN9XkWlYqESz8jWYB70PSj+RY8iQLB4R9283lCyB1JV
	1/02ji4fbyGi3OSfE1r1m8W+7WpnTMZV0OEUhQotQicPNhxDfd4Mnv13cAj3G6GDkiI=
X-Gm-Gg: AZFdTZfHqYym9q0cnBTvUuGwhH3vBwkVA30oTTVRmo/C5sM/Tc9P3qVEzdybQVwZRFX
	DMMDlvNTQA2Ic3Ulx4tQdjHrmJECNATaiKxj9nUoQMnFOUBNAIIEq2IPddwE853aYswOq8ziBov
	3Yeeojw8A2wwTVENz3jAj2FSSm+gaX7p/9N7cL22/6tllmb6L8GBSBTjqRtgEbm+gra+cd+xcUL
	tV7Mx1lsBOlNHM/RxTRY+sKbyuFtdfMugW9dBN7w6Up27o2GUeyAyOR8WCQ/QfONfBC6xCiG6h1
	x2MWNU3A+IAcmxkAsovvGBcw8xk+TvWPZ3D0jyJME9hL+dOLPOCCC6PNvX8XvEgg8A29BPRxGMk
	iRTTYa29hK+SGEtGLjml1hNSBj7IORTqg3pdqKxbHBenV8rrMZvChsmkO8jqwt0bawuiCiNKpaU
	5khBDfX6GvX13w4aO8Dj+HcOkHJxyiOhNtmkE3DcdjYe80VOyR2blzWhVFAM+b/a+DTaTW/8EiH
	ZHedZL7fanh1/S/iYLq+ybx8N4VWiYcSgNe+INvHp6FxRGkLuz5zVKpTtyU2WXI3Ma+J6H6Z+o6
	kg8ker7W88xNg8wCQ1lcSVCEZZowQn+bTDb9SB1d1yZV6PQIDx9e44UtyQ85Rpp9D1dbKA==
X-Received: by 2002:a05:6512:6718:b0:5c1:57b6:c731 with SMTP id 2adb3069b0e04-5c1bc55528amr11924217e87.0.1796220453144;
        Wed, 02 Dec 2026 06:07:33 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5928404e87.58.2026.12.02.06.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:07:32 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 1/2] scsi: core: Clear cmd->flags of requests failed in scsi_queue_rq()
Date: Wed,  2 Dec 2026 16:07:12 +0200
Message-ID: <20261202140713.1614683-2-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
References: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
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

blk-mq completes a request that scsi_queue_rq() failed without calling
scsi_end_request(), so cmd->flags is not cleared. The next user of the
request inherits SCMD_PRESERVED_FLAGS, including SCMD_FAIL_IF_RECOVERING.

With a tag set shared by several LUNs, that user can be a file system
request, which is then failed with BLK_STS_OFFLINE instead of being
requeued while the host is in recovery. Clear cmd->flags in both error
paths, as scsi_end_request() does.

Fixes: 310bcaef6d7e ("scsi: core: Support failing requests while recovering")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/scsi/scsi_lib.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
index 1a4781e461ac..0f6f06c8a897 100644
--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -1983,6 +1983,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
 		cmd->result = DID_BUS_BUSY << 16;
 		if (req->rq_flags & RQF_DONTPREP)
 			scsi_mq_uninit_cmd(cmd);
+		cmd->flags = 0;
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1996,6 +1997,7 @@ static blk_status_t scsi_queue_rq(struct blk_mq_hw_ctx *hctx,
 		 */
 		if (req->rq_flags & RQF_DONTPREP)
 			scsi_mq_uninit_cmd(cmd);
+		cmd->flags = 0;
 		scsi_run_queue_async(sdev);
 		break;
 	}
-- 
2.53.0

