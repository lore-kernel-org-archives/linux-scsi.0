Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294609;
	b=5nGzgOIDSlxNHmQSwVUpl0etQJ/HE8Xpf6yeqeTWxDlr9Em5O6/J/qx4tP6LQBlmg1oH
	 89XbYdZYp3C6hh0Mg7lUhf04JBQwDeOOl2wWSrVRq8Kv/mhMImOaBOKt3+xeP6oWtCsGF
	 Y0EiXb6sYZ8hh0C+bLXfQoLP/7KXXd7L77YvIbNFFXXEs1GNOv+ij/rTfKi7vae7oSN+7
	 QwB3zr8eZ6I1ndAbAJjjc3PNohCwmj+qRVFhNdozCNujaTIyyzBaUm1NtcozXo9yaFSE2
	 mKo7ePkqziMIGsz24iCwO3Mx5Qk4P11/7RWot/s01awRvNIKoJx7ETcDOhuwuLGoZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
	b=eQJ/SI4R6YQQlHHwfOBoB2fk3yObvo8Fmn72N4cmo+/PKgOcCxvZMJjkQRdy+Dt0ovrr
	 cp0QS2plHbsoN5yBAVCGV2R29GNKxqrpuS8XPHiYJiY8w/azE6cjpm0ahMN3ELFue7JjF
	 LCBHnp0dHpcrvE7ZUQ18SNtJa2o/S4CzBI2lDnIsCvGsti6hzZsRwAs3SlxYQvGd1wfOt
	 6zkuuJKmtpCZbuyOVnYMTG16VXuxXo4LI7ffIh+rga4/cLjsRD4ryJj3S962CYEoudod7
	 xNktpTt9M+NpY7g7c2sFrA7dyzPfLYw/rUn34wpLOXLmLIjrmJeCizXtJPJ+F4buOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bz+s4gcV;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E05606A330
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 10:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bz+s4gcV
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso10068671fa.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 02:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294607; x=1796899407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
        b=Bz+s4gcVNkcUxap/PcSiye7YuCOzukmlPvilYC5eWfU/I9yEnn6yn32UVXXe3iRDzX
         mHH0sbkUWMbOCLdR9MOAyZFUeMqMO+upIbz2IFozE9FnMSgHtdYdcXGjLFpK+j2RTFP8
         DvpaE7QuvWZ820QkO+m9Wra7DjNKKl4ORchROj2JEhnxBk2vljsRX4hKEhjIrxhrsmH3
         oWgyf1Ks0Hc1USskHUwdlvGEyOXIta7jX8mmMad6Ykq/2+Wdwrnb0CLWC/RtgSjNP94b
         yWcV+13VSh2rYJnAvZbEAejJ6TnFsaX5NBUIU8qsnFpWaYR+JaHtqQJRJ/+nzew+D7ML
         t8nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294607; x=1796899407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DW9gM+gtKVHSCBIqXimRJjK7iVWnUX/DftZfWWaSW2o=;
        b=jdFuWKEsb6UkffZ7vdvsmUVbkZshmEHWLgGD/D9oHk59g6yPYz+tgEA2yvmS6EC36q
         OYzq6R/s8kSFim9/mgxzYAZNiyWSCxlMiIwmj8ugoVLogN436ed/aRTeCIpMyB39Cf0B
         +kLEhTMZOmXs6N04OxMOLfOK9G2YqGdZWNOZx4bNyGsC/0o4ot23CbaGDyGrernlFOdn
         sJkqMAU1nkwzdnOYhJmBWIInmVMnZDc387TkjRHIWegRr+6URJ7tExHnPLOL+miIJSi0
         bijpUohbtFGYxZTc511p6mHXTY0soi9t9ij2ZvXYmwvGEX+eEKBofWUnGyVXt0SF+Dlc
         3lnw==
X-Forwarded-Encrypted: i=1; AL+hErESuwql9AjQnfO8Vo0uF3cZTKWBZL0BEDLfONAbYjGIl4Jw+u4//WwiJHkwBUiGt3pLqT+lHaNAADwF@vger.kernel.org
X-Gm-Message-State: APuU4Z/r+mTNG8tjfrc0zggyCsPncbqSUzvr2+jFB8kW3H0em7jv1X4l
	BkzwxJu7tTPLgR6j36MHjGDurRirPryhKEGuplxaPNOgv2VphpvFQkyaoN85fpalbhU=
X-Gm-Gg: AZFdTZcVI4WdYsoISFN+FpoOpYBJFlhSdN0qzgeQPx9p+DPvYfeuCHrQCcDvvCc2kML
	Dn6HpOTFZhqXFqAWppeOuX71tQL0pRSwtal6/YrVRoDTXACQ6WiRWU6VE/28iuGY10JrJutHRa+
	MfQIYR1FI8Bq+5+VtImuszXrMT7JX8oZKrgnlMp7uygTQ9KanHqFcchdIWVLfs5duFLCVqv4/Wf
	YpEDmRI8Wpzr39wZxnm0fBB8EuUrs1PkobTY3277TcmtPRFzHxAYMMBTbB1xUKOiBut+x0RnXkh
	t/CFOJ15Lag8Mat5uoDuP/mBa8R+GF5K6EQL8636c8Osg8StotipNXenrKmAAd4rO30z534xt5Q
	mOlIZwPspGhlukkON0LFLJZgwgnh3DUfzrWFsgUczaT04elalV7EzE4bvmRb4gXZjAglFao+jZh
	rH8eY4U6Lnhjv4gtBoa7PQpYobNqz/gqY92uBQpaLygzKqRLiJCclkE75xKjPrWGHhIh6u+XHo+
	G2r0q4D5adu3xMUiQTL7IV3JTTkj3ikptZJ+tvZ4OnrvAXsTS6sYTn+SUU+YXB7HbW7Augspl8r
	PzZTkPyPaQzpFGD145wFiha5l27A13PZpN7lrs9oVLdVumOrCrj4inoFCvCGlK7KiMpFAC0=
X-Received: by 2002:a05:6512:3991:b0:5c3:3a8b:9e9 with SMTP id 2adb3069b0e04-5c37b3181f3mr538754e87.4.1796294607109;
        Thu, 03 Dec 2026 02:43:27 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf3392fsm10638938e87.9.2026.12.03.02.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:26 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>,
	Nitin Rawat <quic_nitirawa@quicinc.com>,
	Can Guo <quic_cang@quicinc.com>,
	Vinod Koul <vkoul@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is active
Date: Thu,  3 Dec 2026 12:43:15 +0200
Message-ID: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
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

Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
clocks are turned off. With the PM levels that keep the link active
(rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
after the W-LUN suspended with the link still active, so the link is
lost. On SM8650 no request completes after the next resume until the
host is reset, and every access after a runtime suspend stalls for
8 to 11 seconds.

Power the PHY off and on only when the link is not active, as it is
already done for the device reference clock.

Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/ufs/host/ufs-qcom.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..cdde7a363d64 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -1499,21 +1499,23 @@ static int ufs_qcom_setup_clocks(struct ufs_hba *hba, bool on,
 			if (!ufs_qcom_is_link_active(hba)) {
 				/* disable device ref_clk */
 				ufs_qcom_dev_ref_clk_ctrl(host, false);
-			}
 
-			err = phy_power_off(phy);
-			if (err) {
-				dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
-				return err;
+				err = phy_power_off(phy);
+				if (err) {
+					dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
+					return err;
+				}
 			}
 		}
 		break;
 	case POST_CHANGE:
 		if (on) {
-			err = phy_power_on(phy);
-			if (err) {
-				dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
-				return err;
+			if (!ufs_qcom_is_link_active(hba)) {
+				err = phy_power_on(phy);
+				if (err) {
+					dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
+					return err;
+				}
 			}
 
 			/* enable the device ref clock for HS mode*/
-- 
2.53.0

