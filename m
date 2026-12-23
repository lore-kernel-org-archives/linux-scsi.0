Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012672;
	b=Nlq0X3ZeKIou+9Fwevx+a3+BjD2iQ7WTEyPGh6sZWpcpoj71fVhdSHTl3thdf/x5Wd1G
	 e6jShtfQCKLLa8tdIam+cMMG5r0aou2wwRQL787nyT5a7xXIznLUs7gJms6snZgOdcx3X
	 Ff1gM4a6z59+1DH5UM+jVqOT0xU7qUGVNqF7InOf+ksV/RpocYbdESA/l8FtoWo9LzKvk
	 ng0xudIoRRQUin5F8gK7xWcugutz1cWhY8gCrZtgLYn78mMHsUwhwVkiQU92+yeloEGiH
	 kAHID+htIcoqNuaHCWpOOcCcDRkiPcctGhiKNkqvwNlgJmSe05mtgtXas3JBBWoy4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
	b=SgxvO7T+2iTUsMGt9bPXSQHPMkbOAjin/JOe7j6i67xk3UnN+M8WFOfdn5f5K9ry+CzB
	 H7a7899eM1CzyJhb4a5geTtGJZ1ipjBcdJPhjstvtO7LCpFsxMTw1tkATGv32Xk10WRQm
	 Go+at4CaNo/m9f8rpvsIZIsVHxJ20v9lSv01+XeL6Zcbm9i9Xbf985XW0VPEE99PVaxCu
	 xGmcaPdYk8OAL7J0nxNnCaVffWCOY2R/5EEdbUSbKLs/mLyd+h4GsH1SjXctYi6nGttXX
	 iNbn+Zqjpjzr77AyQ7h78OXmp8X/DgrR+O0cx0UApFtv3IPYcw8ljmtKlHuJhHwbNOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQyFYiT+;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8D7606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 07:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQyFYiT+
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so1333939eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012671; x=1798617471; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
        b=HQyFYiT+rcYsvuc9pDxoVEBM0UNGqtydwjFf/iURvKaH0SZIHyRfrY08uZN4jMm6eH
         Q3HDk7oW39dlOjsSU/Jv34DBf6eCcMGUYeZNo3V38dryeILH0zvyd60c893LjeeK5U3g
         HWHtIYCGHqSnKxT/qGWLKo8Gkr3EkwuyIBkNaxAQfu2GBQg8xfrqAl6X0TIbaTkJo3UV
         X5z4jZZhbrQMTpAJ0D8wJIEvkXeIqngj3EGKRiUE8wj+z49rOWMjKUXfgzkDcVC8u1Mz
         n26bVHQmv3XTM3Tm49Xd9TlPML8bLwizP0CRp3r20KvZo7Z6LzzqreeUI8Su6dUGOPe4
         NI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012671; x=1798617471;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z574fPOUH93LS6agf606sQvm2OM9D78+OxBX73XQBto=;
        b=tCEWluxnX1peKXVNXNU7CqezKcc7EiYQHyLBPXCDAOAuJVhe48A25Pl3ATIBgPAX+j
         dTlVLd5QIOZ4jTgo/rmraG8yZuvUh8g7w+UratXIUKddh1ken8UehZ/b3QfKBkzjPy9S
         0xUz3Z0IKp+mMq9DK77P9CmjTFxIq09BM8f8YURtXIGOM3vEkWfxbqNLSBMaHcz+amgU
         CV1TTs2zhTlISLEKzpZQSnQLFGMBOWBIviIR1STh8sWhh7FALfZ8Nu88IQzKzNDlGRG+
         10fDRDX25A3/A7jP3uV4Ojm5Xpv1yNQv4dHa9Iju3vL6+BSEWsb201a7ouX5HMN0QBat
         bOOg==
X-Gm-Message-State: AB4q+uHzsPjaiSLeUaCvwTZfXa4WO4h+GMyGTPv57RNgfc69FwBpLjcM
	8I8++IFW9AibREUJHyA6zaLV3n0jP3AJrdrg+lZPpFYwxuHoPObIIwZF
X-Gm-Gg: AZFdTZfNDpWJThbRV5yS0pT9kShop+CJVxYN1XyXVZtZwrGr4G7imI87Gzumz7qyvAR
	LbGGGoMQ70KvbnjPpuyo2nSHjAjbqLemEs6+VnYvCJ41UrjBYtG0bvmMKyE2oYPx6vohmWFUQyc
	6EA6q/NYaJYCafCg1Z54s73JZs7xSRIPiV/HT/utYJkc9jQMgn5ED4/nbumkbIpZyIbjMfiJghw
	irds0qjDrIfPyRHC1JT1QYpBM5/HgHwVX6e335mh7YpDBXpPP3VWSMlLhovwfo+O5h9m6i3dyOT
	fkBT9FrO2ol9HBpP8ELALIn2S6925nZvmUlfQVFHmty8MpSBif727DkV3kM18WXEyDwCV692XWk
	ncaWZkLEi1u19GQaq5dEptDFBTv7ET3wl2VkJcftFz8CkdAnUM7K3yHED//X3qCZJ+dLcAVs6H/
	68Rwzbhe+o81Nt/i0XTD1TbjLegCcVpO9dTkxzVa9C9ZIQZ65OPeOo684LPRjUK7PG5dOhzAhdU
	RTs7satwQhaV196vYcpN4cjHJR2hQ9ajOX4v0dFSoIQBZo3B74hLFJhkMPT09A8hR0rgvOMhECS
	w0ukO0D41P2cCenT+/jbeM7qaZtA/TczT03tSLhK7XwKQkzZrPiZ2U1uC7ovhQ==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr7315542eec.2.1798012671085;
        Tue, 22 Dec 2026 23:57:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm40067350eec.14.2026.12.22.23.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:57:50 -0800 (PST)
Subject: [PATCH] scsi: be2iscsi: Fix memory leak on beiscsi_enable_port() IRQ
 failure
From: Alex Guo <alexguo1023@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:57:46 +0000
Message-ID: <179801266651.3142210.6155767892438769334@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

beiscsi_enable_port() calls beiscsi_init_port(), which allocates the
io/eh SGL handle arrays, ep_array, conn_table and the CID tables. These
are only released by beiscsi_cleanup_port(). If beiscsi_init_irqs() then
fails, the cleanup_port error path calls only hwi_cleanup_port() and
leaves them allocated.

BEISCSI_HBA_ONLINE is not set on this path, so a later
beiscsi_disable_port() returns early without calling
beiscsi_cleanup_port() either, and a retry of beiscsi_enable_port()
overwrites the pointers. The allocations are leaked.

Call beiscsi_cleanup_port() after hwi_cleanup_port() on the error path,
the same way beiscsi_disable_port() tears the port down.

Fixes: d1d5ca887c0e ("scsi: be2iscsi: Add TPE recovery feature")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 4e2bdf7a2b84 be2iscsi : Fix memory leak in the unload path (same driver, same missing beiscsi_cleanup_port-type release)
    - 0c88740dd207 be2iscsi: Fix memory leak in beiscsi_alloc_mem() (same driver, error-path leak of init allocations)
     
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/be2iscsi/be_main.c.

 drivers/scsi/be2iscsi/be_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa8a5..c7c724df53db 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -5359,6 +5359,7 @@ static int beiscsi_enable_port(struct beiscsi_hba *phba)
 		irq_poll_disable(&pbe_eq->iopoll);
 	}
 	hwi_cleanup_port(phba);
+	beiscsi_cleanup_port(phba);
 
 disable_msix:
 	pci_free_irq_vectors(phba->pcidev);
-- 
2.43.0

