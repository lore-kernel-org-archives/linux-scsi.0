Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945992;
	b=mjc2o/AZdElXCq1bnyRhw1EpaEth1UyUUKNeYEj4JZt+ySjwkp3Fyl/NwOhEtoH7iT0o
	 1pf0vjFDHhxgFCUhXfxiTlFS4FyuXNuHOq+EFWWP2mbgdgShjkgma+dbKk4QkOVzIVkoO
	 c5Ny0kwzZ0OXoXp01TRkw3AfXRSNSGxx6hN4gPmDbjOFrKCl7drIZgVuofgNDE+2f61x5
	 DxPfjBVQ3akOb8UFdegqguuKvA3zTPlGeSwAG6jtCK0uMfwllzS32eDfiF1W7hsmdPQdu
	 +QN/VKlZqSA6clBNFbUS7B3a5gDt0/XemKCvcIa2fq3M5XnH7v56ZO8InlNGM7koMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
	b=UcuzpQ9TjZ57R/iJTmkC5xU6sDlmZlCCIAcu1Yd8Ajve1lI6Dne7JWxKyHGVnDU6bxCo
	 LCprfuISZshVxY462+wCygJDLfnP6hBjYqbv1zfcw/RGdEeUMEZYBQj7ZfPZQMFzwbFOV
	 xhSzKoSj/XvMuUBe4h6mdooZ01SYhWjgY/dZRKJP9ILrVpxwMgkBUuL/0qTQ6FhhO4ETb
	 /1AQmTao8mmMDDxiBRo9W49h5UW/ODme5EBm/LGL9CeYFJB6PP9a91NxQjowG1LGNWOP1
	 wEdtc8sh/PCkqWiV5R4rfcLwG1JPkBOmOKPFzKDuhek5VGIR/Gyn4qbyblC+8VrcUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OERFulyK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DaNaPiSf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412FF606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 13:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OERFulyK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DaNaPiSf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797945991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
	b=OERFulyK2YfKPTQb6r2LAcQqzubhEL2uwifdAXmllxiM8leRnabStm+4hgwBg0QjdH2cQ5
	E/6E8QCtNvOUgWP3yhDArYLpHGC48/Oj47DFZZff1qbTT8P20hMDmeympmxBzQwMovIGl/
	yFnxEXbfEQcPIdJg3FSTjf0x3YrCYWw=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-589-EaZLlpgCN6CvDHNaQ4D4sQ-1; Tue, 22 Dec 2026 13:26:29 +0000
X-MC-Unique: EaZLlpgCN6CvDHNaQ4D4sQ-1
X-Mimecast-MFC-AGG-ID: EaZLlpgCN6CvDHNaQ4D4sQ_1797945989
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5608e3fc383so7624191cf.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 05:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797945989; x=1798550789; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
        b=DaNaPiSfPGDlY/1RY2NXF58N9m5CTFsFCePJNVZ3IG4ZcF2N3JtXDiDuvxsQI8murT
         xX+tchTN6d0J+GFJoKDW07k0nBzaGcz1AJElIIr3G9j42SvcNSPJuRINJvu0jqpkrPNA
         uEdPQBR1QPqQmRetcHYCMjvKlVs0F0e8DUbXv/e1rYvlX4dNcP2x1NuGMeRWDCipWJV9
         8/yPkdKQcxtDn8CdVNY1Gi0z+k0EQzd67bV3+8mEi3ingriJU4ZGu29pgRpLdMoUAhAY
         EOmlo7vn4d3lGgEnBMWnaLzECH4+i9waEgsOLyNW4Vu2dCaVkzozCOpQntA/GJe+BCNr
         Wiqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945989; x=1798550789;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7vJxoXgJwCJO0A72OLGCEDSMzPcMlrSwUk6HgOEeBg=;
        b=PlH8MUhgc53BP/+82uRw9M2frv5/jXifpQqCMxxwxGp/bJliL0myXt8MI0EonVi+Ie
         AEl/yu5HJrqg34sfi8xai+OU2y7z1nqC58SqzePo9MXc9c2iM44ISYWn15oGwKGrHclp
         prXY3vQ89PIBvAG5jG1u1TZJxEV8NOP8KECI/J6rII4/VrBkh0GS7suFX6TYZojKGHEw
         g9X4wKbUCD715ACqYC+y2yJCz+VFWw2HZ++q8DVrz2KNeHZr2KrT+S4ku77cljKyATuE
         hp7EX3Rp+qBCCvj0t0WWMxrIglzPJ/W5cgSiOS2y29scdE2fM4PTuZDtZ9x3dU734F7L
         S8xg==
X-Forwarded-Encrypted: i=1; AL+hErERVOoCpBhXpv9lJz/ND3VNZjm7V0KxinmzUZfylZQAplrToeQLD5E3hGrjKMoLna8UnJydjlqg8eIp@vger.kernel.org
X-Gm-Message-State: AB4q+uFmK34U2KMTgUuZ/TqhL9pWbcWK+T/JYYGvkwnPQOl50VAz7x1J
	O2NfjNc/Cc0oMwfR1bfsvDIfGgubtj3wiJyZr/tXAHz0x1+bRkJdMUxUfNpXmblL5FmKewBOVKY
	bFgtd6VvMMziQRpQFzjj6YM5Wro5ba46JtR+jnf0KAnmTIc1nfEiv9TuFGr/8COw=
X-Gm-Gg: AZFdTZeI9Ev1VygQbAyH+K7c0YN3mfxfsM50H2StQRXuMP4CKG2UxOLb2cD+8Kbqq6w
	zjkJWcrWCOc4Ny5q/68VW0MtzrAvlahLNlka7so7P8CpkC52MMIiOM6mjQnwOa7F+or4fXyAkI0
	v9Sl3955Zy5MF+BcqBi9sBSKu7eQKpYV1JM7VKA24PFpC4imecG11pf6nNAZ9iOkokk5aYrCBW/
	wDBktbqhIxdFgTpBtNad4Og3b5OKA92Q4eNJOHY56yyryhHM+6dL047uWqckhZ6oY3DeJ2vxyg3
	eIWVSqZ21g691EBSPAiTIGKFWfIIX/Rlmd6yL9wEZ+A4hAiiyOkjlJr1rNKvHW7Aj/PcilvcW0V
	IhickctQ2rd05FTL+gjB1I1bZJAXL1eDmykPQIcGCGtBx2OurBWb1InHkYxjsThBxZLb3NPpefi
	YuKc9hjJDRToxXq54qaaak8msHMI/od9bhflFe7z16t1eZm5broZo0DydNhHDXSCvY+ZRQYCONz
	wozBi1OBg==
X-Received: by 2002:a05:622a:54f:b0:560:84b7:983b with SMTP id d75a77b69052e-5608f48d07emr32022531cf.49.1797945988269;
        Tue, 22 Dec 2026 05:26:28 -0800 (PST)
X-Received: by 2002:a05:622a:54f:b0:560:84b7:983b with SMTP id d75a77b69052e-5608f48d07emr32021791cf.49.1797945987230;
        Tue, 22 Dec 2026 05:26:27 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm70647771cf.15.2026.12.22.05.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:26:25 -0800 (PST)
Message-ID: <f1a75fd59227354a5e1142d88f93af9c36b6f365.camel@redhat.com>
Subject: Re: [PATCH] scsi: mpt3sas: Fix use-after-free when dead IOC removal
 races with hotplug
From: Laurence Oberman <loberman@redhat.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Sathya Prakash <sathya.prakash@broadcom.com>, Sreekanth Reddy	
 <sreekanth.reddy@broadcom.com>, Suganath Prabu Subramani	
 <suganath-prabu.subramani@broadcom.com>, Ranjan Kumar	
 <ranjan.kumar@broadcom.com>, "James E . J . Bottomley"	
 <James.Bottomley@HansenPartnership.com>, "Martin K . Petersen"
 <mkp@kernel.org>, 	MPT-FusionLinux.pdl@broadcom.com,
 linux-scsi@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 08:26:25 -0500
In-Reply-To: <20261222050019.12262-1-zhujia.zj@bytedance.com>
References: <20261221140344.4310-1-zhujia.zj@bytedance.com>
	 <f8c05147857a8696b2f3d633e6eb533f48f682cc.camel@redhat.com>
	 <ac08f72a3ae5780afcbe1b2d1363b20535ed902d.camel@redhat.com>
	 <20261222050019.12262-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 13:00 +0800, Jia Zhu wrote:
> On Mon, 2026-12-21 at 10:45 -0500, Laurence Oberman wrote:
> > Hi Jia,
> >=20
> > Following up on my earlier mail.
> >=20
> > I tested your patch with only the pci_dev and module references,
> > passing pdev to the kthread, and the device_is_registered() check.
> > The watchdog and remove_host changes were left out. The diff I used
> > is below.
>=20
> Hi Laurence,
>=20
> Thanks a lot for reproducing this!
>=20
> Agreed on dropping the watchdog and remove_host changes. It looks
> like
> you might have forgotten to paste the diff here, so I went ahead and
> sent out v2 based on your description, along with your Tested-by tag.
> Please let me know if anything differs from what you had in mind.
>=20
> Best regards,
> Jia

Replied in other thread
Looks good
