Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638807;
	b=bykFvNDcR09nrzLcoJaXC4IINlVYY7alzcPimVonhgTX5k7PoHPau/sC5FSbooz3fqIe
	 hOrhe51ZeMZO2/F6BLixwtJxaGo/GkBlq4JCNk1M/4cwWCSEDlqPDv9JGsHXy0cLsh7I5
	 W+L4Ah6NQqfmnr3kf+CkTKDach1eY5h+8Fwv5PALnC6Y+Kq8rVDp09lYeP0WKgRaNDaQn
	 hOgokrc56FMu76Tyq8OiGbOGJLWnu6IRr5of+KVhbPpVBUKA3wz1jzO7DsoH+y6JIMXW4
	 g4xk4Up+y9VzRNf/unfQRnOyy6wI7cvqyCvJ06NU4cCqak/uer7SjU+zP/aKKYXk02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=PIW3jdz5pMZdfJ+WpDnxAbhYgFusAWNu+tLdJrnWiJLvvww6atMYBkQlSI5AH9mO90eX
	 RXkH6KxkCXmJ5E8sy/IM8sNKbTCYIZdPm+npx4HUy1LxtBrLekWplrTv8bp8hecXoVaq+
	 t3clJjEYsuFBM+t/EBM/lkCopSYCDKi6d5aLi+LuvTWlZxIuYTvTDdTLK0Z0qEZwV1GkN
	 DgOohuz7vczoIlL/98PKzDTiCqjRC7Uq98bzH15BTu1xkppoczgiBzso/wQu8TZZY9b5s
	 nS5s06oPkcTH1N2ZgYZkmwM7/Tk+v+6I61BJYup0+5wBZaoDE6/p6s8JbfC5Vsoz1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPPa4J1I;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C02606A332
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 00:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C02606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPPa4J1I
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f429e7f22eso21075ad.1
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 16:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638806; x=1798243606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=FPPa4J1I7WRAZZgy9liHYLr4Z5VG1Kcl30cmzQXdwrxIcV27eFpZLE7Vn0HSyjDo5f
         /ZkSSeIoH2wtVgW7U9yMVVoZpwnVhIVqpXBCVZPBPoogGkn7Wo4oooxspzVxNY7UVQjE
         JXRlgifvnOQAWlvW80fN9iWkb4yvWTEMiPewaQ+L3tmUSa3I+vP0Ou86AJ5JHB1FPcQT
         hGu+40+RNXVMngRy8aVFe4ptwSA8pKPPoJ18LTrUG95VOILbJEVRRhvkZpWpOpGnBFWs
         KrEAIKKo2ap+Tq8ILdaFQcAtFwGsN2USev8bJN9DcoAYUVA7x5iei/coQsBM6kX+hBND
         MIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638806; x=1798243606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=tUtYbueS2srEauw/5DfHZMsB7K4FtqSM2rsFaNI/yRDK7gQ9WRCf0v6nOMx7GAgVql
         R0B8eYfrF9v0Thlj9ZZ7u05LTpB57aHa/+mYaeNI2d1gGyxVwkANxnDTxHmqihpst/M0
         RB/abA23YK5lSiPVJ73yAuAzdJkZNzke/ZXhk2LhQ4t1JEK4ZSHldQyheJRYoXUTczPs
         1BBTPvf1PVvpi+1YYtaB0t+XHYn4VMFnmFSLHYhh5yRXRMGiwbMxLjM3oHO6hznKBfQj
         rkwF94UiFzCdLPar2Sqr/nAxSQw9KXC3BPZviulPgakNl9AHcmgiu6XPHb0dSJXS5MPE
         TESA==
X-Forwarded-Encrypted: i=1; AL+hErH70jVQvBS8u+olxty3SYSpaFOlTTDeD+JWzqMyR0dm0ARBIgt1nPF5mtFAZjyZv7FKQ9ViSWeUG93E@vger.kernel.org
X-Gm-Message-State: AB4q+uHtrP9ZpSKcOJhhdcl4x1okC3KrCUGeweUMmxlHpYD/pS52gNpA
	e8N7aIIJ1J6PB5dhAkOSRKn+X7KaFEO7rPz9ul+9pUEqkFr1p6Kid74UEkpa2+9sGw==
X-Gm-Gg: AZFdTZcOykivivol2sOVJXnN/gaJE7fJh/C1QuctK4HPLwfPCC2kGtIhrSjafaZaPC5
	0AI8idregGbStlUz4D1TiFtsKpNAtZ6OBkLLqVaA4s5a1QcAdoWNkTpR0OLA6F7N+nsSAGQPU20
	3C3o+vAayCgKIvk2PIXskmJZnwCLytfEqQwesJrxh7oRtf8WvmBuhP7PYduaNCwf/fuVwi5GpAr
	t+onCpx0Qhx5kOU5s7sQmQv4AOPx9Y/dVLQFkiF576yrvDhF2Cv0SdBKtw3oUfxNAMiMhkEWbOp
	i0HQjUH0u/rsDhWL+z2Kps0LEMnwXkOnHV8byld3SSVmMUfCCVgB8W+d9CyJ+qxMc/it582H/ia
	5aWvFKtgxLybAiJivlSiT9IFp2iOIa0OFmWEQSOtPL++L0dQj5UMZFMrpMj/rrbxEGiJRHXqG0Q
	9pPVaCSTQhjTpnBQkFrAoQlUeYQT9a2sYXbM3rF0Ont84SFA62M79993lufel3nX7BFVzEsMFIs
	LddHeA5o+ZyBHknYi6fp9APZXPH3PvqvsdLqJCV+Fy48ErCYIgdNuya86B6/46/dFQjOTldCqs1
	0LDYn3eyWsfTEiOsLMTyBU4KqtdU3SA0rTKVKAxVzBok6LUdUspw0nsF/IUrdQKmckarZ2LDtwP
	0nrpmsU7hCoyx
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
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
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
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
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>
