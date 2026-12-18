Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553297;
	b=wpNPKEcJ6eml6p+j5nnSydQEgmM+Ez9pWP85WDM6x7aC0YsOF4wZXmgCJP39jJzb99LT
	 Zmo8QV2VX3+X+ddcRpFKZi3jd7t7/tMh48SKlVK2v0y2JSC4djxPgjhF8rJMqu3muDY+r
	 nmiceO1tS2fzsEeeppeHBrJcZVFyFzjBObiy/xTygIgRlR4MGvJNLPUfTb5RX5T8ppTst
	 5mIv7CsucNFzYIsG2op50R6G4YFpB6LAX3MlgIJlxKbHOC4094iTMs4yVEKnS+/vfENJx
	 vjLMOqrU3+4ZEtqHnudVixJTYzeQpaJV6ZH/YV9CM6+GkXcL9qe3xtcrXxOHEN3+SpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=tdHEfpnlm3/BKykwXK5O/19xD5XEHAVUXxmlD2pQxwyMpWsfozOXJ/Zika93d5tSO1Uw
	 OrBYiPliRQZrr1RwQsgYxiBLObOParugz1I6uZlkoIzRk77ORHpuIkSQGoOjuqX0ExiMs
	 z62Zrr+d46q1Y450uTgbrd8G7QwSNq2opqFO6WSoZEm872KTDWdtEHn+7MyfGrLBuVfVr
	 ow0chPYuKsxdtAWuzgA7MJjdHQKEIDFvK2gGVq0NEsViW+TIWWMiRSEq2hUImX+Uz88wC
	 3ViYduZRUaHKA3nVBVCxE4VlFWdZ3PpVqcOJQE2f/YrKevJUKwl4UhRmKQTk91qLq2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="LmnHv8/v";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84695606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84695606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LmnHv8/v
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so24555ad.1
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=LmnHv8/vYJ74K86EGdNVJwJTf0jS07yFGnF5Q9NhbpeiEdbvoUoHz7gg5Hwd8FUOli
         z41UfxbYL3FxgLg+N/mJpXdfBaab0VSPgboV5vFCS9f76MtyNTZOwNB3ZTiV/ek/fKNH
         DZ+p2/MT6B+VTJTEWnUele1JiKjw1XhRN8uDv5fppyKxhKc/4DEou4sg4JtGWeMV8Jf9
         Kv8DLKSKunn7jISLTuI7Bfn0ms++WEngoyzcgI2lVoIr/gYSInlqmnab1NchOkYW6KHT
         wOq/JdtD2627nbcyVZCQiX8tWqGbZHw6rHyUzKjJODBVRDuAsG8jgHsnr7f11yAqNNbR
         hk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=qFlL3FVp2A2Zh7QestEUVZ+r4XEFTVWGtwGdQ0pJw0By3fBaILkf2p56DldWmYOV4P
         YXW3o6kzL1TZNttY5kAFUdDiJqbxxt+JyPqNmuyA1D1mc5AjOIYIGCCkGizT6tBfX+Jx
         7kIA3vqWVnOzLloUwQAFm7itASxITd2yZs9hgbcfsSvq/CdSaryL1VzNh928VE8gv6t+
         XIBgF+typy8Z2lx1FmiBue3CVbK3vlG6JkKCEy4ipVKhMxPFnrMEn1BZVqT5ydmtaBU2
         RqD4vO4hZPFb/VKfJH2hJykEtFhnhympxHcefc21R0q9GXPz+ParhtY53ZigvGJ/3Ax2
         hkpQ==
X-Forwarded-Encrypted: i=1; AL+hErG5OavCB1fXRPEbcmAmI/NP3It4+wG1ehnJeKwCGsXnuRJmYgp75PLjlsvdQi/D8/Zr1L3u40rZm6YI@vger.kernel.org
X-Gm-Message-State: AB4q+uHUcTPRfJJKg1aqgPlRIv1mEtWVa72P0QehCXSQufh7ItZDZ675
	cY2eU67rTaN3nSEMGg79XY5cXd1ImRgXE7+3v7yiXWUJBlrmniGX3N7BXSCR/e2ozQ==
X-Gm-Gg: AZFdTZduZS01n5aXu23BrcwUdYRU7d5oUfX68tY12xypYzw8qYbdU1gteDrSRbXD9PC
	ZMKK3kJbR4+ACbdPSwEQ19L51ekUZq7lsWcBqGpLZbQEsX/+j8ZPZnmVNmoNWuP6k1oWeRmhKuK
	UXvn++IfA/JeKr1Ryrg6RRsLqXDREUwmI4BswRxSeTDUvyrKpThSOUMZ9/sId8sXRBA9ZlHMbhe
	NfaIS3dEpN8hMUbB3f68V1LIE03k+Cl0OEqBZ2G3o+Kr3gzXWNI+Lq0cdjb0kzuCmjv7iKuRrwU
	YCRXww4BXC7PXlSNQzTgLgUA7yDjMAOiWnI0/go5DkLZutStDmTPTN4b0jBob0aX7t7AcQdK2jf
	5ebJmBkbFE3X3hgPK/qaGrN/7Obuwgp9zW/ECQyUEcu/zJdOoAAH7ur3dDYiRtt4NpnxCYRdGhO
	YT2zud0es7+ml+tOJy0OR0U1k8TN0T/YeK5xfq6cCzMzPQ/Wb1rthnyuX4lEas/1TzN0hgKUYW1
	7wz+LEbmkXStpdeOC5JzF1w0v0sdrGaSebFpYteJXmHEaEuh9M7zubseb18pxhOpZPg2OXjMII1
	UjSYn1n+quEAhVKhZYaUhv7d1703fGJUmA3UUSWOI5wyVd1TPxyYm3MgyPG8GxMf6FYgY86cF13
	7OYNTm5CcijD4
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>

