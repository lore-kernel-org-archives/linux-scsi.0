Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874007;
	b=03ctg0vPt9soYzDq8Y0cpjX4yuPNoDT01BBTxqAL2E0JyL5djl0Ze/7tYt1xCSJfaFXx
	 84RBwsR37qaMTJeVROFT/+gwqA2eIjjX7WCiezsUZByKuNOLcU32jSgjdH3pxwzwBkb6P
	 6DmGJC434cwApFXICTvwf/IUvR2SSSPlqWQDvuHxOl+lFeCjvC2/YZPKAmx+aHO3AqX/M
	 s24mSFdkrqqxIav54RODofB23BBXV+ZdKc3brZvu1D/ZOFgpyzSvh0aTulpEwPD8KWSG3
	 hIXphhmUEADOs5RDNYPFoGelgRCEuSri+6yO+oIj6GWqev0aJp7Veuc4naRtFFrA62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874007;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
	b=HoVMP2MCGRqEzIJ6YQ3gfvDhDmMV6CRIfcUAC1EleAm2TeuqzHaecNRCNbIsuS7j+7eU
	 fLY7MmY4ZqP1lxEVUOenzt1VDYas6ursX3Ofb63qLG8knDv8EluiV4OvisOPdL1p9O3UI
	 K1fOlPZ+Yq+rp0uhfkLUyI/OKLjFmiv+LJcZ+igiKnyYbTbSh+Kf2Gf05XHQR6JCKzFd1
	 3lEm1DSooMuu54ZywLawwAe5o+snF5qeTpUcTm/Dthmoq0zPJ/K8UOuOt5aKjQZolsAfz
	 bAfiQbNqr2vpqiDbChdbZNrnbreyniHzqFJNtrCgV6BroGjrjwBarLJWga4esvfwAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VIJXEEBT;
	arc=none smtp.remote-ip=209.85.160.225
Received: from mail-qt1-f225.google.com (mail-qt1-f225.google.com [209.85.160.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB8160D70D0
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB8160D70D0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VIJXEEBT
Received: by mail-qt1-f225.google.com with SMTP id d75a77b69052e-5608ce4f308so2211381cf.3
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874006; x=1798478806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
        b=DKYFzXzvwIeyf84DkiJ8eVap//NY+tQ6BkdO6ngS9JxSklnuo37wl27na+p+c3vXk9
         NYj/5cfPCzOveegEQx+eyku8+K+Q2tfAwTG1OlVv+aqGnFjaKA6eCpyX6+GQBnCnKPN5
         A6iLtwHuaomyevA3Cwi1oC7reY0LDSR89qg94Fk1NGAryI9s9buSQVPMkrbwg2pf6PjJ
         lrtGIrRtjd66rXJSamfRFPoozBK4YGGWa7X8ufJNrVUoBTkrybLLzKXtl+hOnZjV41cz
         zW+MnnJwshmSHYLuk1U3stkno3lYvFnbqTNtQ8p+Y6NlGwtQh8SAyXZRCKOnZ3XlpFb0
         fMAg==
X-Gm-Message-State: AB4q+uGOe5sXK/elWvNP4ndVUkeXYun/TUmOXutrt9sofNIzC/q5J55v
	Z3Dhk78ba5Q45I5zI+vLLa8i+ALGCzAPT8d/rlbni9eEzpUyuS54RoV1syLodzwkzpBYZ5g7KVZ
	xJQeeHVWR1zLPSFjFIZNtoxcFgvqzOeT3Y69VY1do36YU+03mztvvL0twFLMnp8DMMXNrJmzHmD
	K5lUdhBG3qDuRKx7zgirdDtXlB2TlMHY68AiOZKtJ+kHZKMdqfpFUiANGl2PgYTTRoA6HiOu4sm
	0XSlvhiME0upwVa7tw=
X-Gm-Gg: AZFdTZdZFf1IlbopWtplAHPdRyCbaVI5nKbSIm/VdQmUBWP0EOSlI8Dcp0KSPGVGHlk
	fH46aIGeu+d24d4hwPIaPfibRuxWNjfxDEnEWvuus1IwGktBMymMXbMRJRtIZp+TG+dyKxaDnM8
	S+tj+lNpaRaLZNM6Bo70tSl71vOV9piBpAOwoAt6tqPOJaQP7kgnxEBI6dNQKkHG0BzDYOyKGwc
	UobEUWp04VRyZqbmDXzcaS9k28ia1dww/Ilvb33050KmgxA4bh1KcCboscBepTvir5eeUWquPZn
	+3zzpxYKKfRxk+C5lQpRCGpIR405JRMw5V3tKobslZ2YaQpyA6VLORGla4gN0W88qKtgc9JLV3x
	mCwkq26Jy7/DNZcYHWIIzDv2OnPZaAJO3U3zONr81Dt4KWCjxSO/7pR8ksRUE8bNDGj1tqYeaC6
	T8LPxQIgVBsZMxp2MZtem1IVAMJRvH/HIwGsh9oc8Vat0SNn1c
X-Received: by 2002:ac8:5d52:0:b0:560:415c:821b with SMTP id d75a77b69052e-5606a4d2aacmr126282421cf.11.1797874005946;
        Mon, 21 Dec 2026 09:26:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-5606a4cbbe3sm1336591cf.6.2026.12.21.09.26.45
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so4368434c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874005; x=1798478805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
        b=VIJXEEBTHmipY9S9CiPrA9dPfrvR3cU4jMXEa8eNrhBV83HnfA5QTOwiKlmrnMiwSx
         ClrRhNyOt7whVC9rX1oGrt4Jl7xoG3rNI+IUtpalGT77NBiX82piolAa7tx8+E0mYEP2
         84mqfhGdq3H9seH9LBgkP92AogrBxxZYptkng=
X-Received: by 2002:a05:701a:6956:10b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1c1502dc597mr6875571c88.24.1797874004643;
        Mon, 21 Dec 2026 09:26:44 -0800 (PST)
X-Received: by 2002:a05:701a:6956:10b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1c1502dc597mr6875523c88.24.1797874003807;
        Mon, 21 Dec 2026 09:26:43 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:43 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 07/12] scsi: megaraid_sas: fix memory leak of aen_event on cancelled hotplug work
Date: Tue, 22 Dec 2026 07:04:55 +0530
Message-ID: <20261222013500.1464892-8-sweeti.vandure@broadcom.com>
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

A pending hotplug event is cancelled on suspend/detach, but the event
is only freed by the work function itself, which never runs if the
cancel succeeds. This leaks the event.

Free it when the cancel actually stops the pending work.

Fixes: 7e8a75f4dfbf ("[SCSI] megaraid_sas: Add the support for updating the OS after adding/removing the devices from FW")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 387eabe875a1..ffc7933ba65e 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7799,8 +7799,10 @@ megasas_suspend(struct device *dev)
 	/* cancel the delayed work if this work still in queue */
 	if (instance->ev != NULL) {
 		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
+
 		instance->ev = NULL;
+		if (cancel_delayed_work_sync(&ev->hotplug_work))
+			kfree(ev);
 	}
 
 	tasklet_kill(&instance->isr_tasklet);
@@ -8038,8 +8040,10 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	/* cancel the delayed work if this work still in queue*/
 	if (instance->ev != NULL) {
 		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
+
 		instance->ev = NULL;
+		if (cancel_delayed_work_sync(&ev->hotplug_work))
+			kfree(ev);
 	}
 
 	/* cancel all wait events */
