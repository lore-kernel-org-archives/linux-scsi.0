Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013477;
	b=DLhv5/k+Gt7CiXo/oVZ6ajA3/dypnW37opsikAUmVt3IUYHEpcfMyX5uChmA8JLdhZZQ
	 NXQktdgOv4fzPm1Lls0je89fVPz0tvhYMHSSNQol0d2yX5lADgprNr00K/WE9g90WM9Po
	 lXFlnq8WfhRzQz/yUHzH4CJQgwa2WpVfzuESVwOwLTy7pIPECWDF7kMDzg4l7v8GAfNqj
	 Fh5qNANjXz9yo7UoxK7PA7Mf/TVEnYc7LiRn3VyDIR0pbFX/MIC5aIA7Hf5KEGgMukQXy
	 v7utpYkZnfyR5gT2r4aHsKkU9Z8u8saoZxLf+90l3SwDZdUqVL9t12TZUCfisUuKd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
	b=akDLFUue3jW56LvA6XDdYc0zOevuZQjXrUDIKnhYc6h5I7vbjO0z8fp48XWBZDKj9tsl
	 PwWVtSzXTCAr69mZtXv/M4vazyd+Q7ibpcLSSheiatSYazv9b92KJ5t0NbYyCLYAqnA06
	 fEM5c5tbFNxEjLHKYPqz58Itk1vTKie/Ydrs6hlqTcXtoBfRb0uJ423YOPh2qFYzrLxgd
	 xPGuwTD34/Y7y8XGfKQaer18IQzmZiGIem5MNpQg10FB3DIlt1UAxPb/2dqIre2nTe7oZ
	 oYUbtqr/LRMm3N4lbtS4fI7JE2r9/qzwVugArkzVBsViGnY2ixq8kzOsVT8aDcnn0wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcHZFxlW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3D3606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcHZFxlW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1967608eec.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 00:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013476; x=1798618276; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
        b=JcHZFxlWoiys7KjYTHcTIFHIyZEheOYy3wgEu3Q7HyFabACp/1BEZpi/37KA4WLpTw
         teAdosd5diYHq4qn2KvHPeqXZLWMZ4RNp96ZQ0NbnZYZ5sqFR6C8vtP6szpXu9jEEDr+
         KJOHvS2/fcfvydwz0azAJlvhZdiN09cNl9Lyucok9rsig7vpDH52ZIZD0sFmak84rhMX
         3G5MPN0LzoYP46TC20emy1wl7ECcvdQK/BofMCMxOcgsfXCrdvV+TFDCc0FgujXMpiun
         XOb51ZfEe2GXyoTIW6WggcstYffxIWsvlDBZ/dlrWqyIHLLspKjPNQuoFHu35KupmBvq
         TigA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013476; x=1798618276;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuaptMWlR7lNYD/uKNemWB0TYFckGmb+SGkBDrF2TwE=;
        b=urTgbnZv6x6w0t/8bBCCUVj7TzMNRa7okLirQTqyls3IJuLRroG6n9L0P4mZeg9isL
         FDtjgKeoFRUkyDJG4dd85Mt4wCw/cu+PyXc3m2iJq3TGQwcIkIzhUd7NRX1AlA1WxKkG
         luKNaMBKI3/iYE8ZDZ16HyKMVIrHVcVqPozi19cwldbF40zsZTj4rXrEknUXcTQLBxIu
         N8h4h1bPTqeiHD4XMkPkJhyXX6/s/C3cg8y1fdoUFdF4/3vCFL1GQByv28GXGcqZl82Q
         RxDKgejC/o8xrPU8He+z7AtqO62VZV5NElpKKr2/MO5hp5Mi3zCdnKWc4EfGXcCm8Fxg
         f3CQ==
X-Gm-Message-State: AB4q+uGjU5xNKWcBvP855vAfJU8I3wl1u+OY9AveE7v0yPm75wMtUmR+
	xCRrvbG+oUgnuighABlWMUyPc5TF+WaS3wnVjc8PnPeVMKWVJeS41ya9
X-Gm-Gg: AZFdTZc8Libsd1gWEnInUDetOHUQxi9vwsZFmjlGXNr8esVAH4CT0+j3q/MKyNMuBd7
	upxL/sARwPjVDH2i+YX3231QIr6YBerMHTEBW6BrRDy+noiz3dlfEuZvMzEezJGhWt5c21lqcZv
	EIOTkStIuVSOV6dEgW1xBZHNPjuYwfRYvWxM1Fhv4HwZIL5+LMJviII2DJIy8syYBVNJYeOvph7
	uIibHxsAVTt2mMDNQAzpjAYatAdmxMaSv2tbm/TSIT10g9+quSL6bNvkpROYF5ZiM8cC6TWzIC/
	FYXJyNG/A5+De1nxsNpOM0cLdQEKmPFAOXFUnr4fOg/VEhkNqLBWF2gUQJCEN/JhS2OaXl0KL5e
	bPc1V+dSO3MgGW7AI86hzFnb0dNjYKxfgpWYJ6yNc26H7t2eCMof8n9AMeMRURGcO/D3YMBdzRv
	ELxNPn4vGuiCpp0t3V80mc5rKNenGrPBELwQcqec5h6Lq0F7Cwuj19gLRda9LN8IppRy6GRxzUo
	RClIsUTiXbTBOM71kpj/pJ8xns4CqLLp9QYA8fyDYQJ2F4658EH5N1a701wXecg4eQohDArfOJd
	5qUOgjbQz46jRryjYpxZ/I3yPH81oPjkxQDSRgfmAQ5YfZUqgoWvUDBUVgwK9Q==
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr6090447eec.8.1798013475633;
        Wed, 23 Dec 2026 00:11:15 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm1820802eec.28.2026.12.23.00.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:11:15 -0800 (PST)
Subject: [PATCH] scsi: fnic: Free io_req tables on fnic_scsi_drv_init()
 failure
From: Alex Guo <alexguo1023@gmail.com>
To: Satish Kharat <satishkh@cisco.com>, Sesidhar Baddela <sebaddel@cisco.com>,
 Karan Tilak Kumar <kartilak@cisco.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:11:11 +0000
Message-ID: <179801347142.3158229.4933497850938522152@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

fnic_scsi_drv_init() allocates one io_req_table per copy WQ in
fnic->sw_copy_wq[]. If scsi_add_host() fails, or if the later
mempool_create_slab_pool() fails (after which scsi_remove_host() is
called), the function returns an error without freeing these tables.

fnic_probe() then jumps to err_out_scsi_drv_init, which does not call
fnic_free_ioreq_tables_mq(); that is only done under
err_out_free_stats_debugfs, which this jump skips. Probe ends with
kfree(fnic), so the tables are leaked.

Call fnic_free_ioreq_tables_mq() on both failure paths of
fnic_scsi_drv_init(), as the function already does for a failed
allocation of one of the tables, and as fnic_nvme_drv_init() does on its
error paths.

Fixes: 9243626c211e ("scsi: fnic: Modify fnic interfaces to use FDLS")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - 54428671aac8 scsi: fnic: Test for memory allocation failure and return error code (introduced fnic_free_ioreq_tables_mq() for the first-table-failure path in the same function)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/fnic/fnic_main.c.
    
 drivers/scsi/fnic/fnic_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d812d..3ccb46969a5d 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -656,6 +656,7 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	err = scsi_add_host(fnic->host, &pdev->dev);
 	if (err) {
 		dev_err(&fnic->pdev->dev, "fnic: scsi add host failed: aborting\n");
+		fnic_free_ioreq_tables_mq(fnic);
 		return err;
 	}
 	fc_host_maxframe_size(fnic->host) = iport->max_payload_size;
@@ -688,6 +689,7 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	fnic->io_req_pool = mempool_create_slab_pool(2, fnic_io_req_cache);
 	if (!fnic->io_req_pool) {
 		scsi_remove_host(fnic->host);
+		fnic_free_ioreq_tables_mq(fnic);
 		return -ENOMEM;
 	}
 
-- 
2.43.0

