Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874012;
	b=1QnfAsx3jyThvBgqxdIHYX8bwY6ONQeccYmQi8jYgV8JA3b3tGVeCP6DACt7g1hWziJz
	 WcWLs6BaMMsTayMIcKO/Y6aeBij29lJI9SW6Hon7TIx7tzg++ny9W2u6G47HBKtiYQhoE
	 jTcZuxEVPqRCmuSj2ciTyq54KbjT7VLCd2kP2kd5Y/1vyDk/8UWCRahtqsN/pYzmNQlzK
	 om0PRn6cWDRttxvuoesmEAbcGdABQT8YPTR1HBAk/ts8TzPmvhZanO4bJ84rXBllHgRfL
	 dwbeShmohsbfJflVaME6p74Re0+deMNFcMeC6PLW9dHTlyQJks4SLn21FQElOuSnVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874012;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
	b=UTHCWmu+Z4+UHhRaGFO3fIRI/TVxNz7NzF2wsIf5/IUPbgQAKm48/am+vZylw1SVLX5p
	 8LCRXQGA07IibzChMPwzIEUncQnPFys2M0v4hoKrbtPxiEUnQiWp1HSa8G6+rMFqDEKVr
	 RPFtXq5N3rwracyRWpLlNTgBjMUC8lIcnXnThcM2gMzsDrJQ7X+c2Iu5ROdmU/LqpYtOC
	 L+eCK9W6gtPfwmAnqGvU3dzYEq6GMElNti96+eXsMYSARhexLR734yY/CZuUwjcKrZks8
	 2qznqhnFiYBzqKulIJJrUVqcRTzMNx3h+VzAK+yHPqtULX+BPEM7mefynZfp6jZ8aYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AVBaKNkN;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA09460D51FF
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA09460D51FF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AVBaKNkN
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso882676a91.3
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874011; x=1798478811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
        b=eM6h/GLJyV80+WNW0kfFtf2PCYfkApY3FCdeVhvjhMWTKnhjVsN2bOHTgML6EsNbSf
         gWA03C7jFQ/FMV8VeGA7I6u+r7dmF9jBUYw7wH7Fpipfpyjxbuv3sVrx0pBl4dapzDfW
         1L+7QPGBczewqyDuc+uRfrG9O/3HIc6b9qABGt4IhMOAdjEYeDlZ7rb0dA3llDQkq20T
         zFZbwe5zdbPiVb/pbvswx1TrsiJUa0jf4WiD6Tt1hbSx3bIAOK8xMX5jFOHg0h2Kl12f
         fuZYeVNKQsiXLC1LWoelsMhe3feTclcQK6eEjGH/A4CwXmz7uCZioGm5+heShxLd9rSb
         0upQ==
X-Gm-Message-State: AB4q+uFMX41gVHdAq9zR1KWniP6N60kvhU4rvxlQzDql8y74JW7C9kr2
	rwJunnCuHT0YFRPzzDvex3HF/ZnZUMvgNMFir6QtSoZkMwCku0ViUl8ETU1JoStruFEMm8AoSZG
	ylIN0gv7YESfVePGcukZaWQuzU4mznbI4nbG5lal0ebl7W+0/KgkGveFxyL5iXwpHi8Bgxv18AS
	OoMk3gJ7jlmPlP5Oudn/bR14KOBbDWqwj9zte64PDsxQzoG8Qo/kIU1DRp6LQ10cX+GFDvusRE1
	klw9Gvw7+EaBZXkU1Q=
X-Gm-Gg: AZFdTZfLMmbrSvVgFkknbcwAYJYPlFAvQfO5MAdo+BX3r3PwbC7J7hD74cWAknP44NN
	Bjb/o2EkKRytUNSKuek3hYze6k6lvr7bS1UUPbhGH8lwQJwLvgmC+o88BVn+65kL+nbXE5oKrFX
	TTkA368QAIYYboDRBI0dSxVHQrvGtyRwu7TR8cZllrF0R0JvAAeXocM7cyuG029Ian+EcfGVHiH
	kf+ImfHnAk42XkSum1b0R8kc9J5z4tqKUF3YQNQn3/W1GTickA0TxZVy5zR+fP1lpf34msopMIH
	2BZ8SskQyJXVflHk2+A0lBhhto84Y68YSjAz9yJ6Q+rUS23dnuMZe+GQim3VGa54BDAHbEpJqC6
	wsbv74xG2pm3HzZh3nNLVS0vlJws0bAqEvDnPdngHyaOj5wSzxS91OyacE92rl8vQ6Gn+V9JTD6
	rIzhwnKMI6TaftGHd0lnYLlcHLA9ijouLyaQAOz4AJcaijUDYV
X-Received: by 2002:a17:90b:4c10:b0:3bb:aee5:4a53 with SMTP id 98e67ed59e1d1-3bbaee55037mr521085a91.9.1797874010919;
        Mon, 21 Dec 2026 09:26:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm3296015a91.0.2026.12.21.09.26.50
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso2344294eec.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874009; x=1798478809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
        b=AVBaKNkNNRC3W9g7/+1YaauZW+gA7b4x0gvaODRs1D7tBNX+aFmWcajfFJpC6R7rmQ
         hOgpXwW1Y3UOr+M2bjnT9sis6E5mnaCaQ1WKoRVGRDDEGQKAbSIdnJYSFrNm/+IVPpu5
         QjJTfm01vxq5HLfg+JJ8oQPmZw71sda7K+0Rs=
X-Received: by 2002:a05:7023:e61:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c1c3fba0abmr6524884c88.29.1797874009366;
        Mon, 21 Dec 2026 09:26:49 -0800 (PST)
X-Received: by 2002:a05:7023:e61:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c1c3fba0abmr6524805c88.29.1797874008311;
        Mon, 21 Dec 2026 09:26:48 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:47 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 08/12] scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free in detach
Date: Tue, 22 Dec 2026 07:04:56 +0530
Message-ID: <20261222013500.1464892-9-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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
index ffc7933ba65e..aed9f5446544 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8071,6 +8071,19 @@ static void megasas_detach_one(struct pci_dev *pdev)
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
@@ -8129,8 +8142,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 
 	megasas_free_ctrl_mem(instance);
 
-	megasas_destroy_debugfs(instance);
-
 	scsi_host_put(host);
 
 	pci_disable_device(pdev);
