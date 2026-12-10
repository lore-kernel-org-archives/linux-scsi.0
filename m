Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929952;
	b=IqiRYPzyUJgHBt0z5uIv0dW+/C0xf8xizFfZNa0Y7qhIh9AJgv9kK1NUCog+CT1YVsuf
	 t7bfw0Z9VD7/V/GyYKTsRl2vY/zLk0cQ1PSVNyVBe27p5P1GQTdFzqedg2bcXSOi/+XsR
	 /K8iXA6kT3QhBAyrQaGEna5rnxmhU5qpyn4qF4tFL0SI4A1Ofldo2tL4xU3e0/6ZIPR3a
	 z0fXcbfbt05vKXuA/x6mdMF99m2sdowQdjf1I5WyF179nVAGiLGy6Bb9jHY0NFOCqzA1t
	 LfCUSlQbR1f4AFUtg3Z8IgETiDynMn7RoFdBbBizjhX9m7dKlgJ4rmCJZOHUMgZeW+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929952;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
	b=IudtkGhYrHOt/dFwIPlsfxKA14SX4KvZDocvasaYYjGGTdZ0hSWO9fGPucdcbpUIRen/
	 sz2tCuXDyRdDuGIK24Je0XDJ59aRFVU24STwz+selvwiPdCcNBpXwakdfGxPwfyWeWVkM
	 hzMZlFXhjx3GvIfmPf46zpdqBnqkiX8bkHnBf4x+8MXhaICtL9xWAN3r4K/WF67VGESHm
	 wvUXpzHbXGmGoOe40Q125H/3XY0ZJht/DBL0TwGCN4QYPsM6eweeqaK4YodLGOJ3omrbF
	 nagn2lvyXtVwNbZ8qlwYVJXTfzVlbV9ZM7AU8ivIvq3fAUDTtOBYBhEAUf+1k4n3Jjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U2RfdHZM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p4oH1HTA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6847606A32D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 19:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6847606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U2RfdHZM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=p4oH1HTA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796929950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
	b=U2RfdHZMYP3wUc1fyL5tyTwzBeBlhU5QksQcLdaP5U4x+Cf9UPsjw8hK7WUSe08PhDxnRk
	D7ppwVXgJDFSQv68NQEg3fS2XWSNQIb/st0+W+0Tq7ek+mSAW9GlfQZ5a6lSNDQshNaggJ
	Y0H3VR9QyudytrJ8nBDebnQucTLQle8=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-295-qYUC75s9PYCLNqN1j6BZ-A-1; Thu, 10 Dec 2026 19:12:27 +0000
X-MC-Unique: qYUC75s9PYCLNqN1j6BZ-A-1
X-Mimecast-MFC-AGG-ID: qYUC75s9PYCLNqN1j6BZ-A_1796929947
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so865361cf.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 11:12:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796929947; cv=none;
        d=google.com; s=arc-20260327;
        b=V/MsflqSdro07DZFeOlB2fThwvEe4dhFvGV9F1YPCpWGH2s7ZrbzfsmypEuaMXMNo8
         3M9yIdpYs2xMboCUWtkEqLcU3kmlyr6uCGmPDeNHjzcvNdPNhObYoKCLO3Z2fN1ti1Ue
         40CIluHy7yqK5tFPXRpUTq0GGdG/kfXj8our09yBFYiWfJ2GoY4Sdm/vvlZVDhYBovMX
         mI0NrhFmb0wHmw2Q3PKL5agcZ80L3eizwQd8uirN6Jb9CHT4IKeQn8kZ4Wn87YvqNhhd
         QjrDuawQh0LzqpbWJt45c3sVIEQuI8BNNoSPGlbW0lHp83H0HNIaAWTKEaTyDvXHNUMD
         IxPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        fh=0whV5HrA8eFKcBvAGN/IEev+FEbEW5usMqowpvzlGk8=;
        b=I5ex43CaksHwunKQdeJC2wtAyNQeSn2z86AD4T+kJUupWiox7PrG6+JXed4Czp9EXK
         7ZfeEg7ZQr7xW3a8v2qsgEfWSi78epn4ptXF2H9bB8TOz5xDcoCTO6LJ7L+CxM9kYDj2
         2PB5eAovjyRipMODn33ymPrvMyIESHLUgMAvlXez3n7y/NMnVcmjUOI3/NuRa0kYRbXz
         eAOoRQnh21A3bHbXvjPHseUENS+XtyigvnB+2H1CmnGDHd/P7PnUR9BWSESWQKMakXt+
         2xhWisxpVZI2wUmH+VAHSZHES3PlJldUQ7pBP781b3KMtmFA5AJ0kxGfWKpRYpXdm/8V
         mrmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796929947; x=1797534747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        b=p4oH1HTAAYpQjJ/aaF8DonRm/BoD1RhwQ6BsVWoaEwS1xAFT43xX8lFBnDa7Pc6QPt
         efZWugAsxlEKsZpifN/dk+7WdWFyAbbgYnmoFpSxk/7HmSX+PeHMgAT2iCZ0KjDqK2TP
         k7XHmj/NFkkLRNXLd5WieqOa5x16Dgj0AfemFcyPKX4dQs5td8zzlwaCeYzwlPwAFwIu
         9bRa5iN9fZNiV+R5EqMMedzejI9QU1Tpm7Ktc+GOC1+qAoHTs4hjTmt1yurJMjBedAzA
         2+8XELJJGVh/oXzFaqRiscTdoNbi7aKF/unJZuIpFK7duALxONeRuykowf6q3o+lN5kU
         9UcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929947; x=1797534747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OY4eJ8T6rWNGMfLd/xFTXnuu5tIF3R76rpRFZHB1zmo=;
        b=OPGKQu/KvVSdiY7DQGxbMimCd84KvOEIpa7lxA49Z2YuoU87ZLssd+Z8V+xTo+vHOx
         d4ThnLEM1OtPb2ByfteDJj2RLphv3TB63QRrC0V7UiXzNe8Dx0v45912JeBYa0FaKfPO
         o+KbyVCz3bOCegHb1F96y6JXGJBadFPh9cGEdznll+ngF/y6ZhBskGSHQcgkRydvo0mx
         rAdJmP4mwYQpjaxojdXcuoMuhC9CutSBcrFYHrQkYIIKgrMHe8piYN7dOQJk7SA3KtxE
         ydr3Hq0p9+fVhjM+80WDoWHMRe9Cv/YgPJ5aTDJOUXHBU7pICRJLSwfdsXP3T2Ht8Lx8
         MKXw==
X-Forwarded-Encrypted: i=1; AL+hErElUCBlEqdHSDnzV6ncf+62VC07PtFw1imBHwCeoYe6FbN+lmvkt/CdXulSjETn7uIDIx/NTQ/wt5u2@vger.kernel.org
X-Gm-Message-State: APuU4Z+PPVu7NvmHVCj0aTjtGqKejmGZbdaHpk7wL92RRsFrzBi4fxCc
	9HL9qSJggUqd3aMe72mMzrS6fWbxkq5lnkS35LzsmBoQpyHKBWM/crn6ru4bOXGG6O/O3Th4psh
	hKED9Osh51Vx0oOO6djQR43OkkABRuUJa+TWf2grIE7oet33hHSbiQ8kd2DVNMUUMfs9gH82K0o
	2qA9Q9uDlsG2T1NULLTncoLbYn1HMkEvxnpzLjNA==
X-Gm-Gg: AZFdTZcordfbT3BATkjdZciH1sxsPsCEZo4g4A5vMIuJ73dQMT26E3MFrh86H50wajj
	+3L5qlBZAJEbrbO1QC/DICsqYMT78tUZLN+wMN7p1BZgz5ifEpGsPSEbfFNt4TR6C2LzRiNUQdr
	6Rg5omWaTa37p6jb2eWAU6y9M30f08JYtf17p1UVujQTn25JTfjyfq10wSkQ==
X-Received: by 2002:a05:622a:313:b0:55d:3721:872e with SMTP id d75a77b69052e-55e9921b2b9mr10221401cf.69.1796929946627;
        Thu, 10 Dec 2026 11:12:26 -0800 (PST)
X-Received: by 2002:a05:622a:313:b0:55d:3721:872e with SMTP id
 d75a77b69052e-55e9921b2b9mr10220891cf.69.1796929946057; Thu, 10 Dec 2026
 11:12:26 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130073409.232816-1-snishika@redhat.com> <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
 <20261210044858.2960240-1-snishika@redhat.com>
In-Reply-To: <20261210044858.2960240-1-snishika@redhat.com>
From: Paul Ely <paely@redhat.com>
Date: Thu, 10 Dec 2026 14:12:14 -0500
X-Gm-Features: Aa3M54pm5Kcd3qVGImKeG1VJrDiRndsx-OYZK3d9LeWLE90h5Id5AbzXh511dt8
Message-ID: <CA+dkvxT7rfK8noQixax_4fuYu4Z6sOSpQqXfQ64WdqiDAwJfWQ@mail.gmail.com>
Subject: Re: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only
 in UNUSED state
To: Seiji Nishikawa <snishika@redhat.com>
Cc: paul.ely@broadcom.com, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, Nigel.Kirkland@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Seiji,

We have a fix for this bug planned for our 15.0.0.2 release. We are
trying to push this out as soon as we can.

The real issue is that a node for the domain controller is not like a
traditional node that goes through PLOGI/REG_RPI/PRLI. But it is the
node that get EDC and RDF.  So the real issue is that the block you
fixed doesn't belong there.  Our fix just removes it.
This fix tests successfully at other customer sites.

Please watch for 15.0.0.2.

Thanks

Paul


On Wed, Dec 9, 2026 at 11:49=E2=80=AFPM Seiji Nishikawa <snishika@redhat.co=
m> wrote:
>
> > How was this uncovered and how did you test the fix? This has been an
> > area of focus for Broadcom and I need to test it.
>
> Hi Paul,
>
> The vmcore analysis revealed that lpfc_dev_loss_tmo_callbk() hit the
> NULL pointer dereference for DID xfffffd. The log shows that the Fabric
> Controller ndlp on the crashing port had NLP_DROPPED set and refcnt 2 at
> rport unregister, while the one on the other port had refcnt 3. The
> missing reference comes from the path in lpfc_cmpl_els_disc_cmd() that
> puts the initial reference while the REG_LOGIN is not finished.
>
> This path was found while looking into the NULL pointer dereference
> fixed by commit 8dbdaf88f4b9 ("scsi: lpfc: Update correct ndlp refcnt
> when rejecting an unsolicited PLOGI"). The NULL pointer dereference in
> lpfc_dev_loss_tmo_callbk() happened again on a kernel that already has
> 8dbdaf88f4b9. The vmcore of that crash showed DID xfffffd, not DID
> xfffc01 as in the crash fixed by 8dbdaf88f4b9. Starting from this, the
> crash was found to be a use-after-free that comes from commit
> 0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller
> ndlps").
>
> I tested the fix by building it only. I do not have lpfc hardware to
> reproduce the crash or to test the fix.
>
> Thanks,
> Seiji
>
