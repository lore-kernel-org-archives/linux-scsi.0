Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874019;
	b=Op30RKX376ZY3h5q01OvRo/U8lmtEaACcjgIolTgu0sY9CBwPZJ9qmp5FWXd2Pm+hLI/
	 LsvEQYFK/HPoTw3tnIA5HPkCh4QrjgxSejr2fbyXQ+Lxq/d/+IiiR8WcezAxaarP29cze
	 KdJcFFmHgZsv6omtzg85WyD2KVVNfrOBIuZPWz6qhHEGOYJTsK3Pmh/ARaDnFazUpedpb
	 CbrrEUNfM/HjagjcG9mbVk384CZVaAa8QveqkdWlmr3xLKjGgo+xD6oB2L68EwYTWKi03
	 nlUMI2N0LQQNMZYK5UEjNf8ABY0zVADa6U3reDfjW6bO5g8Ita3pd0Wp8DvveMsK2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874019;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
	b=xVkWuQqSrjPBH7F4WsS2789jK+g++ftaSAEi9klM8qw+qyNKHXUcB4dT2sOg2HOZIWSQ
	 a1IXreUZbZnKP+/z8Kp33o9645gvaHn+wC0UAI/Kk98km4QZui2LK+xwpjiLXbVwnZqGJ
	 /KWJZCshIew1oGO/oEELh9GDosBv2207WkvlJpmiKMYyjEMKOKUz8oNtvguS5hOzXxptY
	 T3HySfK1XDm4dxWHuBrGaDJtDRMNyJ+6ZnXadrEnLOfbBmnRr765Dyfik7n+oCfNxpdcp
	 nlGwkYFhiuPgm31w6RIGh0NSUtDedZjYY0jc21naCC7/1ssc5/FXPWMbFRLAJVLkhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P+C61Inl;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6BC6075AED
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6BC6075AED
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P+C61Inl
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3275859a12.2
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874019; x=1798478819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
        b=W62tcWeUnaprWnKiyqGdSbmusdBtAktE7T5kacxL0aUvbOJklWrzKHu0B7Igxbn80Z
         aTzCvnqCnlifaKMsJ0+kxbfFNRr9BsBnlNuS/6VQbj+8ri8r7YZ04HLy896Tx/tA5CrG
         Qe+SywQoRbpNJZRiA4gkgR5R8qicLQtjd3k+5e2+wtB5v6P5MRs6DMaPwNUqYT6vY4oY
         mrETtySAc3anNCt8anph7E0J6mKncHbCJeyR6O0X6+3HoC9DSyFSVYYpeQDHX/GhF9gU
         dd0wuKHQkQpgDzvzuG+Y1f+tMz3fG5IQ8uPt1pnb0mVZpv6UJwig9E2ZsxnEfBQFuUzp
         nACQ==
X-Gm-Message-State: AB4q+uGOihkX1pwLdruJQa3JhFMBkUk5bIqzCnZ1o4p4ke1n5YryO9rH
	k80DG5DFiA3h7jRjSTt9A/3rcw2zyM11/KMGrHdj84vgUmCUTKPJ/U1yvMbMn1Zxk5Cg5ePprZn
	jzedAB3fS3Y6jap1tRL5mBvI83cYZa9DzPmHjMokW2TGgzUMtZGld6i3T/WIZ3eLuvkS6Pwl4bK
	g3ENG6lgM/AYotd9e+gNpT0N0XeFdlBVXO1bvXimhDGptfm9/5tmWn3b5rD/sH2HXVG+vGN7aKe
	5j+SEENv9/5BZa/T84=
X-Gm-Gg: AZFdTZdgdkxepgY8q4v+7aC7xMv72ZdEkszi3+5Xapy6XTx2lq8vEV+VId3KX2E72HS
	bVKJzGKu2cv8t7l1hnH6dh9jLSHXjtNTxOOKApPt86zyYFLjDeQ4iy8Nn6x8EfDqL4nT4HdX0jq
	21AoTif79Qz2Q6MudWcDdD+Z6h0pkKHDiOkTfMq4d++TcjkwXaO/uI+DRy0zkcPYYsiURESpbK2
	15BWuvBRAbFF9EfNaUnhPI7vNydB00JhAoOuldDdpSHonOK6csRgmU47Gi3oOXLDA7cQlOsy57r
	ZBtUTpEfdlInqy1zX+iE6k/l+6xH+mmmLkBUn8X+rwQGynukT5NQHIyDRmNuihRC0ygLuezJnIi
	xuiqA8FeZwpEvOWSrQYazZwQ0g0dk73+Pz1DvS70Tbe5AQRvizz0zZJ868GA7nj2/59pVbJGdfS
	dkEdZtcqjUZM8D8MIMm4vTgOs4P5REGnUrHCya5qft8cDzq17Yf8U=
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b9b6925baamr6169288a91.49.1797874018776;
        Mon, 21 Dec 2026 09:26:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c9340f6bsm4205651a91.3.2026.12.21.09.26.58
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so9147630eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874017; x=1798478817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
        b=P+C61InlGrJk/gY2zSbrdnpCjcnfz28uOw0vS1e9MHmY9N+CYF6YiF11K2K7ADIslw
         ABOuF7a7W2nSqfiY6xG1I3TbqjB7Mv3/gHrNLthhp/FKAAiFBoRgykMYsrMDY0dByUFr
         ca9ojJ1siPwDtnGrk/kKmWxLr8XDwhGuA+P1Q=
X-Received: by 2002:a05:7022:b04b:20b0:1b7:89dd:56da with SMTP id a92af1059eb24-1c1c351a988mr7127521c88.24.1797874017077;
        Mon, 21 Dec 2026 09:26:57 -0800 (PST)
X-Received: by 2002:a05:7022:b04b:20b0:1b7:89dd:56da with SMTP id a92af1059eb24-1c1c351a988mr7127473c88.24.1797874016159;
        Mon, 21 Dec 2026 09:26:56 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:55 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 09/12] scsi: megaraid_sas: avoid can_queue underflow when firmware reports zero commands
Date: Tue, 22 Dec 2026 07:04:57 +0530
Message-ID: <20261222013500.1464892-10-sweeti.vandure@broadcom.com>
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

A firmware-reported command count is decremented without checking for
zero first, so a zero report underflows the count and drives an
oversized allocation.

Fall back to a safe default when firmware reports zero.

Fixes: 308ec459bc19 ("megaraid_sas: Dual queue depth support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_fusion.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/megaraid/megaraid_sas_fusion.c
index 056cbe50e19e..d22ee2efb293 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
@@ -356,6 +356,22 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		ldio_threshold =
 			(instance->instancet->read_fw_status_reg(instance) & 0x00FFFF) - MEGASAS_FUSION_IOCTL_CMDS;
 
+	/*
+	 * cur_max_fw_cmds is derived from firmware-writable MMIO registers
+	 * (outbound_scratch_pad_2 / the FW status register). If firmware
+	 * reports 0 in both, the unguarded "cur_max_fw_cmds - 1" below
+	 * underflows this u16 to 0xFFFF, which then sizes cmd_list and
+	 * host->can_queue. Fall back to the same conservative depth already
+	 * used for kdump kernels rather than propagating an underflowed
+	 * value.
+	 */
+	if (!cur_max_fw_cmds) {
+		dev_err(&instance->pdev->dev,
+			"Firmware reports zero max commands; falling back to %u\n",
+			MEGASAS_KDUMP_QUEUE_DEPTH);
+		cur_max_fw_cmds = MEGASAS_KDUMP_QUEUE_DEPTH;
+	}
+
 	dev_info(&instance->pdev->dev,
 		 "Current firmware supports maximum commands: %d\t LDIO threshold: %d\n",
 		 cur_max_fw_cmds, ldio_threshold);
