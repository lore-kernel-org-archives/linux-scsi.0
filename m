Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452572;
	b=5nTixzalr4JCW8n12mMj4ZDv954NWyQn3doFuYBjJSDFVEisYPojLJgbZAZF5FxKk95F
	 J9mljaezomJe2mKBzRZlLI6i1WhE7UXSJy4MXwvHnjJ4l4cuvmVNNbvATSVqlfyUi/969
	 Q6FWG3LarV+33j96chD0VuOI/fiET5z3cpbVn4WF51+STUh8pDMNJGAbsfE0KdNOwQIXb
	 ROpZId68s1eUhmjFYuaCxpw1NWVpn8r2gzbDNCgoBZ5+VYNO/DDm9zemlf6OwktD1Nl1f
	 6WMAR6XH0KfO+YlCYl//rEpCuA2ie8E44QKe9y16UNboXJR0mmFsjXjNdnageMfGolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
	b=1DW0Ezw9xrxDBkf9lIiMtuUjOJ5Vxj0Ru6hP7sAgrVTMhe3+a3bSzLex3HaXnV8kF7vc
	 dEm09wkct+Y1Te66xPWFx9iHs3Gyb1JsIxNqlWKlNUhGBjCZJlcgwm8afHWpZ9Me6/y14
	 xU1bySwEdkEPhKIx5kVyQd8eIlzprzdUO1le31OZ4a0NjFZphjlnVkD7ZkOHusYPe5XcK
	 Flg2bDKUrRXpb22uc3bA2w1mQAktbeg/TX62jurnwxyOd1Zq9RP4U1VQD4uLzeRK35l0j
	 NZBTKvjY1uhJa2+9pjYgnEgUMwMpw0Vn3bmjjxq6OlmcqVYNp1yBOZDLCqdz6cs2CFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2nJSH/x";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019AF606A32C
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 20:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nJSH/x
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04e3bf46dso2565ad.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 12:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452570; x=1798057370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=f2nJSH/xnIakstmrHCiJuu0HD2OJTakxUEihj/3x99XMbtzGy1Jr+5t9YRXnYpDdRe
         leuRgLC9qY3ay5ue8j7KCE2Emxproe63XcwA9eB/xnLzOEsFytlg+u1l0WKTG2maZTUw
         AM7oHmVEm2k2Wny7JBLTYAaYOFX9nydBkaYR/gISnX6qW28w9S8t0LKnj5+JaSnQ1pHj
         q2XmVzwfmtueZ+OcPBAL3HCVXl44+C98zlhLw4sGx9ZjtwTleRDMepCAoy/sW5BhNsiG
         SZuCLy4wV/4RmfmCnnqJVJKwdfAz0vGZFuIIV9afzagZvJvwH5HGQotdk0lpuUxnbg6g
         YdtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452570; x=1798057370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=B4CQb7dk7QXLm8A09Wxll/4K7B+kCfpeQ2Xera2mkIE2uBhxxtC/8PyN4itCT8DpFv
         eHBKNSM5jWGOZ9CXsOQiIMiWGY/aGS7t6iKhvH4fMSYxay/CUhzUspsyQTYiBJ56iVGZ
         YTEdf2ZEqsYYDDO1lKvWIwxSrHFNlqeuFtxWpR5v0/7MnfdOjCAcohc6335yiqM/ys3e
         rei9vic1W4J7mXAGJvdrcwaIUdi5r6JrYWa3JRb1hXUfhsBp+e+WoMxx/n/mPioZElxq
         uwycajRk8srmwRnoOMrAaRTfmWotNmCAUQTeyIQV3jHEze9ilaxkzMJ4TkhLlAJFByhd
         slrA==
X-Forwarded-Encrypted: i=1; AL+hErFG3FY49VzfQEBqirV0ObVrFkCfkf0DWPnv4LgZ4IvKWHkbtRXytDkRLmrnS4ZyOa4Yc84PfDc/Mn8a@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ7+Ga1YtGJft300qJYDPFYqB6IoJwcJ1D71diMhhLT4V63OVi
	nigZszdu78P1ExbwosJ3vwOOet7c9p5aMzYB6Oi/VWqBVtGuDWpSZus=
X-Gm-Gg: AZFdTZcQ/WDF+xVCAkLzxfLljkJkh3u5on4DqdtLfCSC+H1jg4InTnTKvsMsVLEuXHZ
	eOhVElTc5mRo1BHmqPz6DY406jrYxAH4cERsI4Z493MKPxPNFQdmPr62sIqQcCV+O7kLk24DP/D
	FJ7+C/H2jHo5kAEUWvv5dfWA/Pqhljrv4r2KemTsG2F2oR+Sd/9Pi6arw3tgmLYujH4aQ9EGKVU
	VWS3onDYiB79m9DsSLkhwFhKcmvcqkCxSvzoyiW/Nbq5jYcE/+a/CaE96HiS7PTAp+JK10FqbXI
	3BBdSTl1LxNrbN+WCiNVSzUPoLQ3zpe1S31Yf6+mEBmmbzy/kt5wX0m3AznFuuF0qWD+WGTo5CE
	mas5hNa2hBxwueNgdXXlWYgIniZnhShi6HIPasytsqshFDdj2zYLouNxin3u1KG8/VOd1UzjRLA
	xfKxpwF284aufGh71QKc/zxKWS3Q3DmxCnHMoJ0Aqn2GhletfYEIZ3kujypEuZKY2KsEe+H+oI1
	BvUymspH9EaQV7wMEYq8uNfDbscRTNNZ6QFuoPbnvPIOEgleQH/UAVeR/YzsVNzkvR5lL54fS4e
	8rqCiiQTFLbiDuWgSDKiEUu5Vc7lfPv1EFmT2GQnh351QddxNs4f/+3In4U3nZptbCyQV81etfZ
	iK29s6ALsnowXMZjRvbDoGwL5COIuNOS+SwBI
X-Received: by 2002:a17:903:2a85:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f53ada3bcamr12532575ad.40.1797452570000;
        Wed, 16 Dec 2026 12:22:50 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm57391085ad.7.2026.12.16.12.22.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: pmcraid: Do not put the host when resume fails
Date: Thu, 17 Dec 2026 04:22:43 +0800
Message-ID: <rc-900-20261201-vc-423-c141c2d95bd9@gmail.com>
X-Mailer: git-send-email 2.50.1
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

pmcraid_resume() takes no reference on the Scsi_Host, yet when the
interrupt handlers cannot be registered again or the IOA does not come
back to operational state, its error path calls scsi_host_put() on the
host that pmcraid_probe() registered. The PM core only logs the error
and the device stays bound, so a later pmcraid_remove() (unbind, rmmod
or PCI hot-unplug) frees the host, together with the pmcraid_instance
in its hostdata, while they are still in use, and puts the host once
more. This needs an adapter that fails to come back on resume, thaw or
restore.

Remove the scsi_host_put() from pmcraid_resume(); the reference belongs
to the bound device and pmcraid_remove() drops it. The interrupt
registration failure now jumps straight to the exit, as
pmcraid_register_interrupt_handler() already unwinds itself. That
pmcraid_remove() then frees interrupts that are no longer requested is
a separate, pre-existing issue.

Fixes: 89a368104150 ("[SCSI] pmcraid: PMC-Sierra MaxRAID driver to support 6Gb/s SAS RAID controller")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_PCI=y CONFIG_SCSI=y CONFIG_NET=y CONFIG_PM_SLEEP=y CONFIG_SCSI_PMCRAID=m (object only, no new warnings).
Not runtime-tested.
Trigger: the adapter does not return to operational state (or its interrupts cannot be registered again) on resume, thaw or restore after a root-initiated suspend or hibernation, which the device controls; the use-after-free then needs root (unbind, rmmod) or a PCI hot-unplug to run pmcraid_remove().
Found by our LLM-integrated static analysis tool under development.

 drivers/scsi/pmcraid.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/scsi/pmcraid.c b/drivers/scsi/pmcraid.c
index 34f10df..9a1325d 100644
--- a/drivers/scsi/pmcraid.c
+++ b/drivers/scsi/pmcraid.c
@@ -4813,7 +4813,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct pmcraid_instance *pinstance = pci_get_drvdata(pdev);
-	struct Scsi_Host *host = pinstance->host;
 	int rc = 0;
 
 	if (sizeof(dma_addr_t) == 4 ||
@@ -4836,7 +4835,7 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 		dev_err(&pdev->dev,
 			"resume: couldn't register interrupt handlers\n");
 		rc = -ENODEV;
-		goto release_host;
+		goto disable_device;
 	}
 
 	pmcraid_init_tasklets(pinstance);
@@ -4863,9 +4862,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 	pmcraid_kill_tasklets(pinstance);
 	pmcraid_unregister_interrupt_handler(pinstance);
 
-release_host:
-	scsi_host_put(host);
-
 disable_device:
 
 	return rc;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
