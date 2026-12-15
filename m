Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371652;
	b=ND5V7P6kvzxlDCrBL66bJfAHY52dwvpxY/dRSBo4uoj4n5ur6yRI73ypTqXf03EbG77R
	 uf4WyrUJ5M5jz8IlPOsyhfr0je2PxbauvTC66I5b5dfUyItZsV3hXA5GZM2/51lqttK4u
	 pRf6kPoaswy/fNsrvNFr14LQAsJ6m2XFYcVHlxGq3N1QNN8k8fbWci9JXjwVo/Lj9NKNj
	 nI3FMG3nJ9mbOAMTkPPen7nnsYimQ2M1GQmX7P9ZXdHXSFIFlSTRczSECeC76hm3Cz5bH
	 dSbQVU5vETP/hdLx0lY/i8FZMZGurfQzBTm2Xk/qHo4gPOvfkIZZpIEipHOtiELcVcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=U3LntoayC5bjzQPfb9IrZiQcCqoVYpKuTPwrj4842PdjGtuOUqL+J+5XnaFS3CJPTdVJ
	 SbJutr8vNgiPXUffMfDAGoTnU/NjQMjsn8vsBHrxZrGeQGIoON4p4qf4JGSJBBLqCOyhX
	 5TRCnoZPDIuojMla3P7BpxRk4V0Xxa0d6HAhrPAGkUkpzh0Dn8bxKljKG9tWoaE9vpM92
	 0CwsRRCDyeV2fCNywrFxPu+DaikHt4LI1HY1lhAdMTHHpxOBaff0IemuiulF9uZmiyusX
	 3a1BkBkLHr0HlR9sJrG0KhTQRVTr2ZXw6bPA5TXP53EBWGvwaXadyP5JucUClnP5NFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49E1606A337
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49E1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UIKS+5ze
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfd94c032so903855eaf.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=UIKS+5zed2CMqhKxdKAP+LZBM8LnrWjzgms3e1JtY4jkojSAFzfQpxLUetrQXN6A6S
         nii3/qu33rR9cEakCN41X+khPCijVXgw1N/rUt7QZynqblneuP+p9Xudj+/tZOKNWQQ5
         ll0WrbPRzBk2TQKPtQftfsywklc084EWmAZHlvmZSf9o8IMq0ZwfzIa8yf2FHwk3xRsA
         TR/gFtgWC6srg6LIVQ6hl9JFdUtBspwOprlraMncBITKNJNJu6DWCW22PRoVhJ/abFUq
         cSgcCMAeVJhKloVYg7PvH3WmbkhKTpQOD/qdEiiVvTGmV635JK5pdmbgz4XKm6wDUYia
         H47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=DkGBNv95iyNWJzMeFLM0EzRBdl06pUswp1ZvR7SRkYylSiAhZ3ybn9WMX92Hd9UWjg
         8wwIpZgcoQclS1OJuJ/ShSuNrmWJ6/inXTxgSJPoSdmREKainiY70zHtxwPwzwc/AZCd
         y49ewiAUH3jqGJIi5dgyzjV7UlnwdvWQk/ZHT+P6p2CJGzgUI83lk713cYj4hrM0RoqI
         7l41GKZUBG66VWY6Ven7PaBKlyRJ/e7/6Ydner54QZpYkqBrMaFIh5s1IyftQr9Nr0V7
         N5ohBRprvpgExhYrxA6OgHdgB5Z7WJ8XWinSpFjOEwH9go48yzKLsblUmooTA9VzKPBf
         XL2g==
X-Forwarded-Encrypted: i=1; AL+hErGvkMTuxR3K6JbNBAtL/6sy4vaqwBRr8XnBS9hFgp5fCrtOh62c2V78XmBTIum1FessyS184f9ePbry@vger.kernel.org
X-Gm-Message-State: AB4q+uHUlEtolqoVywXtehRqJMD/YxPPcsY5CjCKQLGl85uwKY++Anb4
	bcMZedhl68oxoIAQcGgyxXmel+FU6RgwmySQ6DZ1Iyq7yyVYn3eASTKVPp+Lx2BORxOBeoy/Qm5
	NZ3PnNEHY+XpLCw==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

