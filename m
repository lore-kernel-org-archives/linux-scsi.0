Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220456;
	b=HLKNnf9SQC0gVba1SOPGGMHuG5am6/FQSWvElQXdVuqhpQgA/DV3waELXvokis8FgIHX
	 pHJnlp+PiCgh8nPdqitGlojvuQOOFB4rqJjaey4XpMiYw3mcJgsDSt/aLvPFMUjh+fRdc
	 H9366W2EOJv3Y9dMVn/Vtln5cZ5TD4MjXVW6TiKSP8Zpbx8pPA/W8GZBj9tr5LWMzTdBM
	 TnaHGprQqn4XhCYgaMW5S+v86SiLxnSZP2SEMzQfLDfx1tUYEgkpUpfdsBCBd19Exnag0
	 cCM+UmDJ+NvfTqTfdGLL6+ym4ZGU91KU1fN74whB624VkcYhkyGnw0WqES4C5eGY/KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CidjR/9q+pIRgadu6qekRD+VvA58DsYF6uXpY2KWdXg=;
	b=BIS5EajiIBQpe5D+kV/yqHklhnvUDkWnCcZiNh3ndwgWOst+iUiJAjr3nmBm0Pnztq0W
	 KY0VEwIm/20ocZl2YbWekBd/rk1cgX1BxPjZYlOzW5M4iQllRSYJf2mJ1/H6QQlUilQPk
	 NUBYBQ/Ee2HJQC64d6DY4tgwdJc8TXpO9HGIMZoQ6y9LYzHoe7LLqNKnqowuIrpBBhNHf
	 bWEuElnEa+R4j6mnWABautYwStmmyyZWZVqKDcj/NJFbFM0/P9Ua83JsiwYmvMaYe9Zqb
	 4u14IRgMvl1PYmnpX6Tl8BA5W/49qpXhvgqkkJnl39obuOL1zGK0hsCMawmWAiRAmVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=plby6nNF;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0543606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 14:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0543606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=plby6nNF
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1393968e87.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 06:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796220454; x=1796825254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CidjR/9q+pIRgadu6qekRD+VvA58DsYF6uXpY2KWdXg=;
        b=plby6nNF+d4EwFghUGvzrtDf5e+cwbyr8GVzFTJqSnY1Ov24zO+dS3nVJSVbZ9i1n2
         lKt+BZh5eezhagprcHFHAVE/YoZNmX9lA92JBUOwdfWDJr0PDItmQ0szI9MY03QdFtxA
         F3aFJSPw1kRu7Z/jSI6Qf9hXTbheY/c4C9TP9swAvIwJr4gxlylFPQd1WQ3x89NTILNR
         fDLLM8gv4e29vh2CLj1BXBnxZsMUV7nk+sxFWbZ3C1UtZynb4jCqADQ89NGgmFIS4HKu
         cqDwbGYrLKNsVrzVMjd4lpSmeVcFOAjxKvO/hcf3ZMqQlwTXSfH0gg8hsG8m6Tofa21c
         iV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220454; x=1796825254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CidjR/9q+pIRgadu6qekRD+VvA58DsYF6uXpY2KWdXg=;
        b=rk5DmT8lKmFYewrOvA9m3X033b3u/VV/nGlpofdeEtI+89B/WdRFyppkfTU7rqlmK2
         3u9hBw86sHwScMf5e0uGw2+CxSS75Sto2JfQpwOdhCtYByFVrk+s8CcculawgxI0Itso
         oe9VkAHOpb92aAGQ/G0DTD6nWXU/yaURV7FG5xXO00PUGt0DiVEb2uNHzMKdC15WDIqR
         5ZMK4TVnGQ8sH6Fxq+YZJE+5P0pCh0ecOgYF4BGPADTDffJz5M7boUVTLWnkggpWr+rt
         8j2+30PmyosVYXMIoosTqlBQlXPYiIWdwks/72CkF6fBCdA/eqnx2L7QgxHszc6F1d5b
         qnfg==
X-Forwarded-Encrypted: i=1; AL+hErH/wOjP1H/elr+I3LFK2FrhrepIo8C6J6ghUxKrMNfZi55vCpVDg3g7CV2fXjjj8ggfHBHOCHqlEpyD@vger.kernel.org
X-Gm-Message-State: APuU4Z/DJsYY5JPitbrf7jti/8HTLUA8n78JiwrqBM1yt/s0CKWcVfiv
	3Lm920qKj0+t4AFntPiXo5Dr0N3kcqlvcfezm1ch+q/Jxf0ln7tAAUpHW2IPc2zTvNI=
X-Gm-Gg: AZFdTZfF8qmGQLXTzPIpyesWrwib5JF4c/G0aEwlHUdz/HtX5Uk0YHlDIvu3dVXXsQ8
	9DAiEp9p4Ui9D9YRxyjpxAbCbyN54lQQp/6Ts5R8GGq6xiTGtA8zWLUdniJc2/auZdZsKOaGhI2
	QfnIU6I2S2yVqelpoYwU8l3CZPTbeS4tfB8xL4L5mfnanfqtFgraBWD+ZlwBn8sghh7Y5ov1G7K
	CL31W87uu30ZBylpUBflsjlVa4bAt7WQR7SVfTnqUQUCdB7qGduxxOkWIv+DPrOXwNr4EB8PcdQ
	pjdt25ta2lm2ULuFrx9u7DNOzTvE+tntBqhW5wTFSmuAVAmhytc4EKSCqvcYFfDnNQ56urZsCzb
	8CBYnR+IkLNXcle6NPV+4jcOOdE21utvo29gFCWOvTgdH+P0UxeCwivK89ag/I7QRfDbhmLFJ4G
	6q6WYle7S+6ge5ON9IUlfg6WLPfZtQRiIrGw8IVYLz+5MfWjfsc20R6UeGsmHNgQ+ty9S+feFi/
	xs1QoqjI5JYKk1W05spT/eHRX4zIf3aQnApgyu0fccLlIKgUu8YqLBtg26da2qRtuex5YW7p9ap
	ps3C0lsEvstIHNNJcuPcs3bBQwv90WDXBqI8z8SfSTLgoL9OPYR8f7Rwpr4VNBmLJyeIyg==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12213607e87.5.1796220453874;
        Wed, 02 Dec 2026 06:07:33 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5928404e87.58.2026.12.02.06.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:07:33 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 2/2] scsi: core: Resume the device before an SG_SCSI_RESET reset
Date: Wed,  2 Dec 2026 16:07:13 +0200
Message-ID: <20261202140713.1614683-3-vladimir.zapolskiy@linaro.org>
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

scsi_ioctl_reset() resumes the host but not the device. A runtime
suspended device then breaks the reset:

- the LLD may be unable to deliver the TMF; UFS sends the LU reset over
  a hibernated link to a sleeping device, and it times out;
- I/O arriving meanwhile resumes the device, but the resume commands
  carry SCMD_FAIL_IF_RECOVERING and fail at once.

Resume the device, and through device links its suppliers, before
tmf_in_progress is set. A failed resume does not prevent the reset.

Fixes: bc4f24014de5 ("[SCSI] implement runtime Power Management")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/scsi/scsi_error.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_error.c b/drivers/scsi/scsi_error.c
index b8d3c6f2ad33..78f24adf4cf9 100644
--- a/drivers/scsi/scsi_error.c
+++ b/drivers/scsi/scsi_error.c
@@ -2758,7 +2758,7 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user *arg)
 	struct Scsi_Host *shost = dev->host;
 	struct request *rq;
 	unsigned long flags;
-	int error = 0, val;
+	int error = 0, val, dev_pm_err;
 	enum scsi_disposition rtn;
 
 	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
@@ -2789,6 +2789,8 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user *arg)
 
 	scmd->sc_data_direction		= DMA_BIDIRECTIONAL;
 
+	dev_pm_err = scsi_autopm_get_device(dev);
+
 	spin_lock_irqsave(&shost->host_lock, flags);
 	shost->tmf_in_progress = 1;
 	spin_unlock_irqrestore(&shost->host_lock, flags);
@@ -2839,6 +2841,8 @@ scsi_ioctl_reset(struct scsi_device *dev, int __user *arg)
 	wake_up(&shost->host_wait);
 	scsi_run_host_queues(shost);
 
+	if (!dev_pm_err)
+		scsi_autopm_put_device(dev);
 	kfree(rq);
 
 out_put_autopm_host:
-- 
2.53.0

