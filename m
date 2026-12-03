Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300604;
	b=NbhZS5GIaCYT0n+sWN++Uk8CL/4V5d4viArhT30MbO/bBE58iFNw5eNQz4qXG3dog7Bu
	 QhQzIiOfoKklkjZs6qNCnlgjseJJ7W8J/YMvCGIGXOcD5xqi8UAo8v0v/S9Tbsvye21sv
	 EVTCFfLUWwOY7ySZf8rgxY1tFtSYo3lkPe16NmIvEg2MwZ0NZoeJYhqdsHYw49Xw+6Niz
	 L8RZudK13x09II+qWHnWpOqeIcJ+1hy/S0ErwmtXlqnatRU2s6OkIL9fLCpJ+/M9R4c5y
	 cc9+LLkJs7Nu4EdN3JrK/7GyvJRcgGiAjA4Zw3Z2DyCy/tHXvP4qYUvP5jPbbMc4cJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
	b=SDJy2SgzhvrYNq01m/rvqLU0pyFXNDTD6xxe2DWwiQmXpJgBf/NdJex4x24s4x2cKlD0
	 SJldndEoPAKFPU0y8UC/w21+rHsMzkYuIXImihHwd6ZR0jTcbxQA402krx9STJwINHo2+
	 vFwU5LqGT2w30OcVZa8X5B/gd+ccUfE5nwf+DJ6vH4qZ0nKRb6nedkV+k5LPFCsgBPfH+
	 ETd0CWYZc1Nt7ynPT6fT7yij+f4gpQ7863ZGfsuvxbOzROVK0XF/dxg1NepoTJ571Vq5v
	 llKxxeXcObZMnubl1HmPxTdyxdl1rga7J5BLDnCR580boCpldw8vBpLe9RtwGucGSPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F917606A32F
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F917606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHDKj1091149
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 12:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=; b=Qvzl9eZ1VvGmIMrV
	rzd3B9oor831s1b2G/gqatUqOKwixMQHh9BZbnZ5dT7Mg8IVnA/C8jXqfZNNAu2m
	T3bIrcFLe6e950XfHRg3kdO3AMnLWoPpxt6hOJvqhvCK3/G9lGSoWcoAeB7g1QEh
	j6JqiEwxmqotSOYoNgp5DvXloOy1nhVWb4jRLcBQNmQICHJWVajh5Kk+kdHY6n10
	ilXS1K5h8YPiI8FiCSMzJxoCtlhws+BHNEH52HvCudKh4td6N0vlsgvxFICkBh+X
	ckJzMv+ftILxnM+khDzptikDLM2AlYzx4BCOn91Fdgr3d6VKfGXUTGcGHttxTkK3
	hEPHSg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtfp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 12:23:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f052777c7cso151884435ad.0
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 04:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300601; x=1796905401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=Rmxzwz7LRb8TsY2STUqO4uT6NZ+PWoZGTFCFySb1u/UZrWJQU1BUCf+oe2Vhda52E7
         Jx0DztJQgRCIKr3giLGRItEv7HLr3FNrV522BYSulxoQJ6fiQcuqPkdMp+vphvc2MkLh
         C36bRt7PwzmCcE+swJ8evK+ekjLqTGY1Bscf3gDAsboF+F6ZZ82yhhvie7spNj26X8y4
         raxsESxRU+g/39Dh186b+hCCmcZdeJyjnQSNNUMylVzhBFrmZgrByvW8F3DZ3B9qrdrm
         dk5FAYfEiOYtqFSOF0KECQzVEmNCk9e+GugySVEwE+PSMecuGBB+CfK3thBNztZFCYGc
         ylDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300601; x=1796905401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=Jq6x6vuNYoOokFtWwtwsTCC5HBfayeCJPWpMjgN3NbVLXO4L9A8nOY7mk8leSusoUe
         id/5d5vXBf3rnt5ilj8nhbONqNcWPz1dpsHABOXyC2rHXuRcwPakxmCkY07gGDKsn1zu
         2Hq2lWj+r7FMx5tt5UfaFGp8OBUrPeXwSGiP/BczjL+aqHdVyWvSgYbHdwywwVF6Dyr8
         oLwYQ+T1e4YgknDWld7GeeMXD6FfluqLtsTqFJ7GxBRsQFVcEOhYQIOWLyfRpzgWSjOG
         yB+DNspTX3gn9IKdnfnqYGUqThjtd1cx9Iu1q6Sz9WpQrz/7zfUVL9OWy/vsZ9UvP5Cg
         7jmg==
X-Forwarded-Encrypted: i=1; AL+hErH55jeWqR/zmjPJtJdGTgdqoONkYZzpmsEKfH9bcTgZeepznWSdT1CWIYt+/CJ9yE+689Rsy/DuAxfe@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZSxFnrjqGsobg+aFMJr8eXQgG26uUkI4JRouXlQZJKxqirahB
	IEpCwfIoBHIuoU8922kPW51Er5DM0tsXRxQVEERaUOgZcQ2Fj/HsN48TV+gaB4UHX9b2VLxrf8b
	4jNve8MWjo6+hA6yEUgNGLOXd1+2X0RmagjZgqHHeMO58jwSTYrcrR61o8//rRR5K
X-Gm-Gg: AZFdTZeJcxP1E9yxa8DketU6Cp6MRa5IkMAXTCWNtzTzVYJyoYMiPjpN7rlxkX7wGNl
	ZQUB4N34mCXq5mKAh8/hdUI8aXAJRcAkE5NrO6yibXJmeIJNzeuDOWJ+aemv8rk3pTm6VT1mJO1
	N036rl20Hgbry38I09shRD5qcTRldThlC/XdoZvtMRV/dPtY7+BiLCdt74cRuVwOz05tjNZrp3A
	6xpA+zXrIsqUQRpQMxWfnbVuVcZLfkinCy3TrI3QWgPq8ZvbjRwnMHHsxti7gdC9/phW6y9NVnS
	wSNw/rTlwSzuWRr+ucaMWMkTCVeIZqDi16tBYAwD264yXllO4PC5sKqGwD1BZBELvExbk+haN1C
	zGNtoKoLkW81QGMBD5oa2Li1idmeirTraZVU3yF3Qj7GweywOfrNRxYccsvqUSlyeztjVTn3qvN
	dlzsvB+w==
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035976a91.28.1796300601412;
        Thu, 03 Dec 2026 04:23:21 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035947a91.28.1796300600922;
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:27 +0530
Subject: [PATCH v3 6/6] soc: qcom: ice: Drop exported resume and suspend
 APIs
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-6-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: hJ1j0reOLUFdq3HM1K05iTBR8r6WxvYc
X-Proofpoint-GUID: hJ1j0reOLUFdq3HM1K05iTBR8r6WxvYc
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115f3a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=bm7uJUhLXrpyL1Jry5kA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX23E6p4n0l5b0
 epRRN6yX/NzycACXT9Tp40XLm9AQ7ETm7gOKWxp1h2fc9BFedkBWRD0KHKtZYX8qshCDWkZ9wKf
 IBTfhZzTG7uC7Zu1lx1ejV7Nd3WbsLU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXz+B0Y92Q2oKZ
 /N8XZGjrc/pCdmOm+fDBButHzg2Uvds1asXOILomko472KzlYZkPcP0xln51Kg4PiPbuul9IzPv
 txm6Y4RzIeTwz3mQs0kZNU7cJzoz+FS4VOpXdOKv0Z7Pi+liQe2HDKuzmW9qP1QFpXgat/k7MGn
 BrA/nIGkbp2QNpqURY/HXTz5iTLf4x6EwssOPAnTaQWzHZgFDLvGxGBBIsMEoJT+WZ/OJbuJVUf
 AdIz4BzfXUiaisfpFe10QURMaWvNweSrZ8VTySEJ56jrFjEQLXaoKI3MsC+q+JEq/2LMmKMyiSd
 qCBQynbHYrvJFbsm43AN8sUF7inXoJ0SjwpQk3cIxu0v+Vt0rq8eGGvYMQDriBXs6Ya11Iq3Y+1
 gG/jcXcFIbWUbjSPARgbk6p4AUQYQaPHc+QBf3IO2OkQtB1Tb0AbGbR7P6SI3Trp16J14oOlwr5
 eSUqUV9G66JPjW19EPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

Now that storage consumers rely on runtime PM device links for ICE power
management, qcom_ice_resume() and qcom_ice_suspend() no longer need to
be exported.

Fold their implementation into the ICE runtime PM callbacks and remove
the public declarations.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 19 +++++--------------
 include/soc/qcom/ice.h |  2 --
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 1fe1f1bb21c9..6246bbf8968d 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -344,8 +344,9 @@ static void qcom_ice_disable_clocks(struct qcom_ice *ice)
 	clk_disable_unprepare(ice->core_clk);
 }
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_runtime_resume(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
 	int err;
 
 	err = qcom_ice_enable_clocks(ice);
@@ -363,26 +364,16 @@ int qcom_ice_resume(struct qcom_ice *ice)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
-int qcom_ice_suspend(struct qcom_ice *ice)
+static int qcom_ice_runtime_suspend(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
+
 	ice->hwkm_init_complete = false;
 	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_suspend);
-
-static int qcom_ice_runtime_resume(struct device *dev)
-{
-	return qcom_ice_resume(dev_get_drvdata(dev));
-}
-
-static int qcom_ice_runtime_suspend(struct device *dev)
-{
-	return qcom_ice_suspend(dev_get_drvdata(dev));
-}
 
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
diff --git a/include/soc/qcom/ice.h b/include/soc/qcom/ice.h
index 4bee553f0a59..b17f2df0b75c 100644
--- a/include/soc/qcom/ice.h
+++ b/include/soc/qcom/ice.h
@@ -12,8 +12,6 @@
 struct qcom_ice;
 
 int qcom_ice_enable(struct qcom_ice *ice);
-int qcom_ice_resume(struct qcom_ice *ice);
-int qcom_ice_suspend(struct qcom_ice *ice);
 int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 			 const struct blk_crypto_key *blk_key);
 int qcom_ice_evict_key(struct qcom_ice *ice, int slot);

-- 
2.34.1

