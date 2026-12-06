Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577645;
	b=oF7CVHnZDh78m0lX1VxeUw+S4Gdr+VgsicF7BW4VsOKRwRTHsWe6eb92HRIVeCyweQXu
	 mr9cDq7ra3eDxSQTBwwKMaZbKkti9Jfac31ORXbtJDoHbgTSYzrISYPwLIGm/Yv6ZhMr8
	 fYoKU215/8XbuFW914wqz+QbbuO/9vwZQ5iPPIRsUdWJlQEACk3eqauhJKK9/eDyRW7V0
	 ViJkqkS7JqK3H+ndKNmeTsf29PqbGC+lCVyQbeXVnrUS+gKLPpbsxJ+W46Wj8uaRunvqN
	 VnOxykPuNNN5pVplN/2HWT+ECgMN0omuRSE66IPzaXYi/ADyACyYvYrvqk61xZEWrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=ROYXeeGF/sLWnbiFccXivsibL6i2Q//tPKLl8z8vQZQ=;
	b=FoMFem0QKYmeYjLJ5C1PSJszpRGsUUVb7xoUycEGbcOGmUOMGBxakSEe0j6v7Zv1NHyB
	 fmHQj9A3Fx+S/cPLgGlifBncAlW72l4Z3sW04vdEsj2JEj5cQVzeyP1mJUZPMeV3budAh
	 V2pbSWngtMgUBoZZveJz9+/gup1Er35DAE2z5HG3IBFTe8SYwoo2fKZD+uwYyESXT9MAC
	 H6i4ClIcijdolQZy4LGRaayEq9dnDBO6x1iWpI0NEG/OHsUOVs6TffhOEAQ27WItLlMQZ
	 58ZQuv9Arn98D/jQDK5BasVrPDmywpR9HtM7n/z6EWtWirVUsNP1kMRtCwwaoaH20Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Io7Tko7y;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4258D606A32F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 17:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4258D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Io7Tko7y
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5249367c88.0
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 09:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577644; x=1797182444; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROYXeeGF/sLWnbiFccXivsibL6i2Q//tPKLl8z8vQZQ=;
        b=Io7Tko7y5XmtvXC4GKnT3YZQHBBqBswckCcXLr0LNwFZK4PjbzmEtW1opSwXRy/fLa
         M5RLiAFSJkxsYdc1PI/czlA4WbknOvw76Mhsu8tyDo9gUWB1yda2mfTvrDQ9fiiciDkp
         kVtCvVXRHXh2R3MWIeG48VX7QTcmcWxACy61ET+0Sn1n9kRzglRxB8X0Gc4g/Qy8cs0f
         oKRk/2y/mfUwFqeQt5+sDqvP3aCV/UvbNTBdBdxBb2Knta1afa40pG7+pQTZHO94/72h
         hOOWLX5A6dIFMzPgUzV6ADgBZhrGG2MujK8ob9RWRBzmpRh0LXR21gNeFffxm4EGIY3A
         i4HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577644; x=1797182444;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROYXeeGF/sLWnbiFccXivsibL6i2Q//tPKLl8z8vQZQ=;
        b=g4jyT4tRbxRM9kJq/dXN5AG9SUD+O+4AA3+VjiFPLGDCjX4X8fVD7VjoB7u1QHPiry
         wnEeglgmO5IuNzJaOq/32T79pWy8caU6TyyqMdfsYkBq/0zmnGeh+vAq1VYY6ZsN19EP
         qYkMCgumS4tuwmerrXEObxcFrVlcOXmGPcdvAoNJOQCsbB3YrPZjyHSsFgwO205uDXM9
         0MAabIP7qfOjDuIvcmEiUaAELtavS2by+6Js15rj9XcrP1NAvwB/GeuvPKIsGtwMB2Er
         cN0/ZNU5G1hjAwB2ssrkGfD3C4JgJ/8bfhM2apwmeyrUxcUzWSnGwA0mQRFANIhMefJy
         9FeA==
X-Gm-Message-State: APuU4Z8qloTtMYMoHKDCNuiCh67fw6zXAOdjpwYbxVJUAvhrgzv+S4l6
	DSB0Pqp+hfvFcP3DUosLSjrbQQxESAPan+eNwQI3gbOjUtBK4y88/ickA7H6EQeZnJso2ZND+Iv
	D0NoYuM84Qw==
X-Received: from dlev17-n2.prod.google.com ([2002:a05:701b:4651:20b0:1b2:4da6:71c1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b14a:20b0:199:4f68:7710
 with SMTP id a92af1059eb24-1b5d7064481mr7655319c88.2.1796577644080; Sun, 06
 Dec 2026 09:20:44 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:40 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172040.3906027-1-irogers@google.com>
Subject: [PATCH] scsi: esas2r: Set .owner = THIS_MODULE in esas2r_proc_fops
From: Ian Rogers <irogers@google.com>
To: Bradley Grove <linuxdrivers@attotech.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

esas2r_info() registers a character device via register_chrdev() with
esas2r_proc_fops, and esas2r_exit() unregisters it on module unload.
__register_chrdev() sets cdev->owner = fops->owner, and chrdev_open()
relies on cdev->owner and fops->owner to prevent the module from being
unloaded while the character device is open.

Because esas2r_proc_fops omits .owner, both cdev->owner and fops->owner
are NULL, allowing rmmod esas2r (CONFIG_SCSI_ESAS2R=m) to unload the
module while userspace still holds an open descriptor to the character
device. Any subsequent ioctl() on that descriptor then jumps into
unmapped module text.

Set .owner = THIS_MODULE in esas2r_proc_fops so chrdev_open() pins
esas2r.ko while the character device is open.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  An AI coding assistant helped scan call sites, verify Kconfig tristate
  eligibility and Fixes commits, and draft the changelog. Build-tested
  as a module with LLVM=1 (x86_64 allmodconfig) and checked with
  scripts/checkpatch.pl --strict; not runtime-tested on hardware.

 drivers/scsi/esas2r/esas2r_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/esas2r/esas2r_main.c b/drivers/scsi/esas2r/esas2r_main.c
index ada278c24c51..fa9c2d855a23 100644
--- a/drivers/scsi/esas2r/esas2r_main.c
+++ b/drivers/scsi/esas2r/esas2r_main.c
@@ -608,6 +608,7 @@ static int __init esas2r_init(void)
 
 /* Handle ioctl calls to "/proc/scsi/esas2r/ATTOnode" */
 static const struct file_operations esas2r_proc_fops = {
+	.owner		= THIS_MODULE,
 	.compat_ioctl	= compat_ptr_ioctl,
 	.unlocked_ioctl = esas2r_proc_ioctl,
 };

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
-- 
2.56.1.915.g69d5ec7298-goog

