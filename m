Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020765;
	b=VQ4zfXnuKkRIOMr5P3ZmDw5cVvsKP1hhLfBhqPqcQE/USBGmQatiZGq1iR3R7LA0tiG/
	 275CrifondP4AL8p2mRr5BSkkXH3988R3khjspcNd7x6OInM18QueJTGDH82uTzrfb/Gy
	 UJ0hZ8vn2RUFSqZt+rQ+HGlpiVZt3gt3BPiSBgkVehNSIHU3CBBhe90QsQabagXAu8V//
	 3T9azSyQMI6FmMx3cEJUQJFOFDoJBLuuopkDUos55A6C7jvQ7uN78tvyFaO6NfIpXFmOn
	 TIOvvXKwn/XSoeU4TVOmcVTcLz3kEK+VBmQV4R4+ohVQpbYVKpQU6cIzyJDwq/4xh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020765;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
	b=lx6wClucFH74rX5GtJkQDYwApy35p7UNyhiHqpusA2Zf5Xhzaf8K5Go4i92FZ+dWclKb
	 h441z8Eo+sO3oBqoAOBvAWT3I00tG4cZoQaPvEX93Uy5Rh4Jxh1ItTgTaouNn2NVExlGN
	 EnSVEclLFT9O6g5ZuOCdS+NAktUekYIUqwO3jTO31nPTCqKsDVWuRZkaAlWyqS50Mbz2U
	 akSk5ku1bdZv+Z9tCX2w6TEewMYeHCzIXXcYnHm0P1ztzVJXDVMyYIRr54UeC35NqeP++
	 2rK8NJVYKB+xE074+7mpbURFp8gpQaU9ylx8OP4bgYGHk2Qhu/XJFFmhrFaaFpOH0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDI57RV1;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B02606A336
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B02606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDI57RV1
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1058949b3a.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020764; x=1798625564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
        b=M4n2AK8e7HvEC5CGXnm+ww/CeZIZqEAbimhdkzgurLeBs9goWO88te5nhot00viecA
         9BnIHnbHZGT+IX2YHaB6733cIw+h9sAYWtPnL4Xvv6JrqUzQuMkRNhT93ry9jwZu4sai
         tCpChiKsw8uHQJcyfp1CZLrLJTuhlbToCnjyi8tR0hrn0G3nnF5TiGZRZlt2nn+NVpPh
         C6Ro0L5fHK4rI1nG9evN2Kt51gmUD3hW/CqZXWqVv3D06NgHqG9MB0OReC0x4V7Sc7el
         Ve6GUj/GUzKH6jZAo7t5zVwYhhOg8oqSsReCW2aCZxYynFBkl6hsGVN8Z2+pAYy4TYiO
         iXNA==
X-Gm-Message-State: AB4q+uF4lNDQFUFp5il2mmkZ5Oo9ATcEce9UX/1vy9tZUs54IYSYQRUs
	90vbov55OzD8XEZokp77UVPjvpnmpDe76877wqMrhshXHD3sOTXGN+f3FovkUsiuGnMbUjAn5yy
	WXKSfv9HQKp8Zmyq5bbFjPKPEKGReA68e0n7zfKRFg6z1blM4ahkoqOlxbnzw5skpfX51Ti2tf1
	B+YB6gWgW7EyU4f1ESt1+V33BaL6Bg8GFWVLM/h0y7Bnet8eZvVkBVS7n3iaWBfmGsTi4/oWb/B
	Ngaro3G+kHoBEhpses=
X-Gm-Gg: AZFdTZdfAdrgx715/vVSc0rGdEKgqfR1j5CWg77RzXtIw+Zk0WoHF9lxietI9G8y24/
	ER3D7m9425bXl832G8UippERHQdiHdWucYFpDHyaeIDP88CYUCaojh3S6eQmsZb025TJoBenAdG
	muibbtXqWAJCXcnmuRZtNjZNq3HkjEn2NQj79I0/MMTQxkRiKw/kwPrV0ukbvH9sdNu6IBaKo+j
	vyrLqB5OXbslOoRQKY8klmx2ztTnsr01tus9hkzqRD7AA60keXt7YiMyQORb6rDsPjTIBdYmiS6
	H7NgN192zU3TP8vy5bbL4HO92kj8Np3UoE6IkUqL9zUomKSWkykTXc3sZy1O2G/+rdHIF1qhV0g
	vz7vStq5UmubXtlq1KK6AZ1il8iK7ylHbxnulqVXI9JpOXNUyYXh0gmFrkirWIJdKSIHcIrjKE9
	IaQoZayrV/Cw11+QkLvxsQlObGcinBYKTWv8yaOiJedz/R/GQZfgM=
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr5153561a91.31.1798020763936;
        Wed, 23 Dec 2026 02:12:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbed7689f8sm572348a91.2.2026.12.23.02.12.43
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7607efe98so19095935ad.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020762; x=1798625562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
        b=gDI57RV1o4AGuMK4ZeHY0vdU3I1Bgf1izuG4sjN5LhO9XEzMD1MmUsI10yxyGCUzwi
         O+pcHNqTG0+i5QzSrvJlL3JXn84yHhHk6ZLPWXI+lzI8m2uEWFj9Q8sdtvG929E3oyzI
         9M8pOUh3IzaSMMc8FDLxzHFizaqdmMyXEkHGM=
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44708595ad.14.1798020762496;
        Wed, 23 Dec 2026 02:12:42 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44708325ad.14.1798020761976;
        Wed, 23 Dec 2026 02:12:41 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:41 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 08/12] scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free in detach
Date: Wed, 23 Dec 2026 23:52:12 +0530
Message-ID: <20261223182216.16251-9-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The debugfs raidmap file is removed after the memory it exposes is
freed, so a concurrent read in that window can access freed memory.

Remove the debugfs file before freeing that memory.

Fixes: ba53572bf02d ("scsi: megaraid_sas: Export RAID map through debugfs")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index ef35d6d795b5..89062d4084be 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8069,6 +8069,19 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	if (instance->msix_vectors)
 		pci_free_irq_vectors(instance->pdev);
 
+	/*
+	 * Tear down debugfs before freeing the DMA/driver memory it
+	 * exposes. megasas_debugfs_raidmap_open() stashes a raw pointer to
+	 * fusion->ld_drv_map[] in file->private_data; freeing that memory
+	 * first (further down, via the ld_drv_map/ld_map loop and
+	 * megasas_free_ctrl_mem()) while the debugfs file can still be
+	 * opened or is already open lets a concurrent read() on
+	 * raidmap_dump race a use-after-free. debugfs_remove_recursive()
+	 * blocks until in-progress fops on the file return, so removing it
+	 * first closes that window.
+	 */
+	megasas_destroy_debugfs(instance);
+
 	if (instance->adapter_type >= VENTURA_SERIES) {
 		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
 			kfree(fusion->stream_detect_by_ld[i]);
@@ -8127,8 +8140,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 
 	megasas_free_ctrl_mem(instance);
 
-	megasas_destroy_debugfs(instance);
-
 	scsi_host_put(host);
 
 	pci_disable_device(pdev);
-- 
2.52.1

