Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924614;
	b=p/J6CGeUR2WAFEIli53kXKC7UtOfKzCf9cCjVF4rhRczhkWK6YN+lRMM7pFu9gpK+a0d
	 jVQP2a1J4xeFhA6RgE0dsqPgiZMv16SE2w6BynkzFEjJA9LqNFdCsOZv4GtqAaDYsT6UX
	 z8S0ZbzzpjRqgGcPJNXlBUgQ7JAH7N5ph+Kp0p9ul7vYaDtBp57el1UYu0rnr5GBt1bj4
	 aWkh8HQXOctR9Dv9BFrSPWumymTkzN2lsUmT7dY3pTtFQ5pmf1bfRHB1cmmlfu1zodtr1
	 ob2fHAXr3LqqT8PfRB3z8Gkay0DstKewDRRjkQIT7SeRkDIhd4wlsePC5NJ3FCmwQKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lw08d6VhggCxOhCCKH8lPWJV8YUlXb1VTOmFIHNz0pc=;
	b=AupCTwGXfw6xwwaZZJX3HuTzqZ7IMFiscCmtqNX5M/Nd4gtTw4Tsq6ByeK+8rUDDVrNc
	 RMOBXeXRweVdJWd7gH9qQmAi6PATet/AkBDtOdWUk2skDs5Gd3fQkvx/9ZpsLflBPtwu1
	 XbQGE2xZOjlv1BzS8zNxJ5UVc8umFN0bBQXye0bo83QbcCaJUmoHDJsRLNsrbwbVOiroH
	 +BWTNG4g5erlDWVx20mC8LgVRqd4CpeA6XbYpipZFX2r1ZS0mMUiYZeEF4b2cIIBkpufL
	 rHe1Xtfd58g8As2pteCf9DF3EzavNBIBmk2OTyxfOg6aavCIZpYnICIK70ye5+aU/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHaEMUNM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CAB606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 07:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHaEMUNM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso612370eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 23:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924613; x=1798529413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lw08d6VhggCxOhCCKH8lPWJV8YUlXb1VTOmFIHNz0pc=;
        b=NHaEMUNM8DxLU6JwyiKd78WIz8pQqtRQ0CD4h0V7X8kys4K//eX1ppe82iUmLF7zM6
         ewX47c2SxmyYKvoAmhnAPNtksuzWHWwp2Es1tfofBNEetmQxfxjnL/PS47AYjtrCTfBZ
         lHNn8AXa6csOUjWjOl4ifv/g8AN/uG8wa7t8IrGzA/Yhw27OAWlyVg3mZAjuLhHLxQDO
         BNEMlziZXX8BfFIChqKMFxYb3E2W3GHco3AKJe0G+xHlPQRo7m4/H9wJrD975OUY7xfe
         h95kD4XMWMiztqyB7GoPZwuZuh5tU0gRCadAde1SGfeOMRfRnDy8JMrADdtUe3YhThtI
         zGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924613; x=1798529413;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lw08d6VhggCxOhCCKH8lPWJV8YUlXb1VTOmFIHNz0pc=;
        b=2FGt6rkPL+MNpStzCgwliNWDQj5Vir1DZkLulK3XlHxGNFFuDqUgSJx0gXKfgXifpQ
         l914Pa6aDHKEhVQz35Aj2Hkb8NSp+h0nvjndvOCpwYxXovkiZHZ+glrfX0+BEe0vif6b
         yLy8HcJ4eeZhqL3cCrV2DlRIiFwOhUJmRB+ySNPmugjAkMz15OwCgjQrkhda3f0O/yZ5
         DYloa5XMbUCIEc5Z2UnU8wb1X3w7z0yDQY0KjT90XNctvq5WZfekZXHlGMlg0yoe1PJk
         NLOfu4HqutpQLqj5GNxkD2PVuc5WXvrsFg1N/h3AOQIYCKYu8RdrglokiK5+8Kk+ucEi
         GmHA==
X-Forwarded-Encrypted: i=1; AL+hErE8eFRtvvqPvIF0SzC/1IXM/ORhv8rr6Q4yulpgEov4a2iljbLh5piYGjY1L2KS0WjbTVHGYrxGDD/D@vger.kernel.org
X-Gm-Message-State: AB4q+uG0ggNQKoZmrbq1PWsJ4vo/i2fKNue8DA/5XDoy/M/WjFIt0KUt
	W2Bcm+bOeC40UWqzwALdRIGZlRW3ID8IFf4G2gGeQpIBhzwZG8pph/KN
X-Gm-Gg: AZFdTZejTgT3yGplntrXaxBAAAJA/4ljCmogQLch16nI2nbAv0fimgIEhTcVIARxuYc
	rzLG1ZWMvZr2fr7KkznKZjo/d7t6vNlKT455VfBbe+DoDruOqSrqccgCLDZDGG+mMqLrrznXsGe
	bmJe25WxelfFn1M9UL732G+GSqlVQUBztIzAvKoxLfqnezzp7+SF75r/rjQLt5j+KU5gO0TAAlR
	PkJ+tIl3sP590RqS8whtEvE+aHeKcA0MYJ0VtiSm+C8VnbvLq1t+3vmhkfU34Th8ZmqH2pAEfiC
	Wd+LianpvQscM7FnWhFjkA7mWiTW5y5FsmKwYO3P+o3dbNp2k+j1DXIR01+wpH6wkHlwdcyaFMS
	Xu5B7xx24UP3DCMoQOfLFRrdp3yEMYhkPsWAgLEE6dMDseyo7nnvgU1tXWP1uUlEjdMsDYmXhXz
	iztmo5wn8XOYfJy6siWRcQb9c+Dcc/dNJi7etWtQug4Jsl6Fd4XNTxzgMc3sHy8dVeVEkGZqigU
	tnx8+UUWC/R3HbR1YTbzy22R6Uyy0d5QCus8ABtbqayF2OTvgy94wIj1Gt5su6s9NlmS3U8U6wo
	dwLvBR8Wj3kbrcPlTusU8vMSMuNspXgAqrHuheyppKwhean7Oq7bv9lDXG9G+NJ9aiqS3TNFHCP
	kkb3YTGu+ivaVDj5wCzugtlSWDCoJWoF1Q/9e
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr1980562eec.0.1797924613068;
        Mon, 21 Dec 2026 23:30:13 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm30105628eec.22.2026.12.21.23.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:30:12 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: njavali@marvell.com,
	James.Bottomley@HansenPartnership.com,
	martin.petersen@oracle.com
Cc: GR-QLogic-Storage-Upstream@marvell.com,
	linux-scsi@vger.kernel.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] scsi: qla2xxx: Fix missing kernel-doc for rsp_q_in parameter
Date: Mon, 21 Dec 2026 23:29:59 -0800
Message-ID: <20261222072959.423878-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel-doc comment for qla_chk_cont_iocb_avail() does not describe
the rsp_q_in parameter, which triggers:

Warning: drivers/scsi/qla2xxx/qla_isr.c:3912 function parameter
'rsp_q_in' not described in 'qla_chk_cont_iocb_avail'

Add the missing description.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 drivers/scsi/qla2xxx/qla_isr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/qla2xxx/qla_isr.c b/drivers/scsi/qla2xxx/qla_isr.c
index 33776330956c..54f7d256f2c6 100644
--- a/drivers/scsi/qla2xxx/qla_isr.c
+++ b/drivers/scsi/qla2xxx/qla_isr.c
@@ -3906,6 +3906,7 @@ void qla24xx_nvme_ls4_iocb(struct scsi_qla_host *vha,
  * @vha: host adapter pointer
  * @rsp: respond queue
  * @pkt: head iocb describing how many continuation iocb
+ * @rsp_q_in: value of the response queue in-pointer (producer index)
  * Return: 0 all iocbs has arrived, xx- all iocbs have not arrived.
  */
 static int qla_chk_cont_iocb_avail(struct scsi_qla_host *vha,
-- 
2.43.0

