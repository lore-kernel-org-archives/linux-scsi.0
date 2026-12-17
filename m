Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527639;
	b=vzEdYUHCWccUkQNWqjI+zaJ56q0cJz8uu1FQx8qe9hn9Q+z5sP6QTqTaTqqOda5Zo1Jk
	 QaA0I3tloN64+HgWnBNG+xe+lsSSLmTgmpDS2LIHLyj03qdZnH7FxIhydK4viQc18NlB7
	 wePWhDU/EVGsOxrFic+MVDSW30OD/3x8+pu6Eeg4ROCF0HwC4WJOetdVj6CiVhNBq69oy
	 DhTKO7Pr9K80g466ig1w/3U+JkXWSkffr0AEQGBT1U1fWGcStQ4uYOzcuMxp19twK5pYb
	 S1yqbkhI1KooIIEwEfqDrTwRkpva+kQ/jHoqsysbhwU803SaSkb9zrUyEBSHrNTQ5qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527639;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:Cc:Content-Type;
	bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
	b=gmiOGaF3W9MdmcbUfySlcB5atqSNuLRfbJvuRrMHWB3GXBWXZ44JimXQTQcSOMQqF4AM
	 oAEJvgtEp1SjkP+l9kK9TZAPhDGZfZMj5hqCQTLQjC1qwPGvKCoYeyb1U0fhMqsvMhoi2
	 7eE/texxz8zBqQ1vDnoOjO5uPN4A8GYDJym+e/fhqNT1vcBXDNIFDnZYFPBbFJwHnitqX
	 r37zuJdNpP3hKfDohDYlqVMljyNCR8pCpL0nVjItSGJHNagxZKWKFOarfTXqlyD5tGvoS
	 ddHIFAk5ouWKnBLsn3DoQAHx7VFtrwq5tL8l+USOqqEesKUnqL6pgLBvm/lTwpFUp/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NYd8yGne;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="LO/i9CzA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F2F606A33C
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 17:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F2F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NYd8yGne;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LO/i9CzA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797527638;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
	b=NYd8yGnem9p8pXHNMQjiXxQje7+DPo7xvWKTS1IwSIpkbb26PqkzXbLddIXvV7ZDDUoRGL
	VPFFuk/K3aCGvgxGlloivrjeGwwrEMMejIahlxkLN/1uSZp6KDZmkAq1kkujCH2MK7MjcM
	77nQOuuys2oMna9iXtcoemkm1cedICU=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-121-oNlflroCMgWoalA5cmo2Jw-1; Thu, 17 Dec 2026 17:13:55 +0000
X-MC-Unique: oNlflroCMgWoalA5cmo2Jw-1
X-Mimecast-MFC-AGG-ID: oNlflroCMgWoalA5cmo2Jw_1797527634
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3acd4b46482so4702331fa.2
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 09:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527634; cv=none;
        d=google.com; s=arc-20260327;
        b=nZh1/kx/FvIQSB/LfjUaOfxfI/KD3Txglnjvmwu53mwjSnLxkXLhpd9IMX2F8LYcvg
         fWzlqnJfeDUfdEYVEDS42+NAqWhxOEqb0+SL1ssAzL4ck81du4WJ+kENUQGZ4SDqWuyZ
         O7fLinBsXc4dh1jpoaKVI2mOTQysdHfvp86fo8Yf0MYV4QwyIPc8oR53kWQ1zu0RqL1f
         QSdja2USvg7DY0bB4fgsrd/Af1NpNV/6BarK3LVvJKhL3Tpb1gkoAm2MamlUboCvsKzX
         CMp/FoyDRWGhDwkwHYPvMkVGTKjqj5ZYIea89FeK1TMP/uFXSPuhImqAab/VCcQzIHeV
         1wmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        fh=J4hWkPNk00X8nOPLeXSgJiI6wS9tIFcsjRLk0zH2yh0=;
        b=O0FAI0OKVjD5MrKwdAo9lScSSDZ2e41v+gy6pHS3eojJR0DM9un7N3d0Mupy92USxj
         OlxmjU3CjbBZKcfpUaSw32MZMMyvZcF8/XNsH5sPyr+9FKrSNMJGnQ7YH6F4z+xVeVdn
         i+lcW3aOyGlwm8Use1bK9Bk+bM1WI/zPAfO+cSzf6vwTXuFXVEkxbxAdjwhpIg/QrxDH
         2mGOhwGxyV4jFPKrgPpWEsSbyMP6yW+M1Z3+amL9KVaoZYYsKO5ezGqChXyyhYPRXcIu
         rwH+7Ay9cc2osCZZ46rFSEaUQtjHh1wSO5iQBqfc3qUYxvL6bm8CgEjePLECi5vea+la
         C+EQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797527634; x=1798132434; darn=vger.kernel.org;
        h=content-type:cc:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        b=LO/i9CzAz1pyU5qBEboNxHO0gvupxgW1/gDHUcun8cv9HcXNdLRRyl8AY9KQHdwAr2
         7oEyDUN/o+lf9iYl/l2e5kQI16vbenxI/fibyx51x98okjPyfld6eMu8ur+quCWWreXE
         7axb5qTPzf7B1b9smNz+6dYm0Vk2/YaXnp0t2HN0M9WZdkcU+i8g0vwcOBSGNzdI/UZa
         KqrSTNX5ND57tQsjA6A+bbTg6Ossod/PsONYurdm7jDmB4xrhlKs39Y+V7VT6V7ZaoHt
         3gmrE+58d0vKv3WHMSUOmoMQnIBuJ1hWTAOBd2mUgARPXFpS4xeuc4I9/LMlK1cLXih7
         0d3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527634; x=1798132434;
        h=content-type:cc:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fEd/oqSHWZzFWQC5FuVFwBEZpffJkob68m8GtuSvHo=;
        b=2GR5KRGlUYN2O4ek4FYxfyFIma5roqU8xRyZTSUNU4sEcvHuFSgAYbmg3Kj4Gvtp6o
         UjiF5/ILIWiezeH3uClNiHAfrFKDv9loMMpuQfKmDnQyPhFnCqXmYi3Nm+dJVvIvC+NR
         znyTzhA9sJa4LeClTWX0bsHX/HW5huZGjmkdzLKwuSdvAPR7YJ9uHV0NlMFJG/WT0E2r
         NerqVxHB6nzfeUYE1c63/wKGedKEfuauc8GKKH60KoQeN2c4GF58W5A2din5hlnTq03K
         Xjfc1mdoxqlFLfmY5H3F3CI0OqoJwDH6xpd5J2sGVL9BuqHyIeT9mKeJmEfGGH4M151G
         dAXQ==
X-Forwarded-Encrypted: i=1; AL+hErHcJAYK9in2h9WY5evBJkwdbYcMj8dS0HkLxb4XYpovgWFgb+38s5c9I6AA0f4NzZ/MYt7Y/UDaZuCU@vger.kernel.org
X-Gm-Message-State: AB4q+uG8vb8s7i5mcn4lFz0zq68ZNTE+vOaPjw/RflkG6uRLpq3WuTFY
	fVEWsK8oVDF4wG7I0dNTojVd25XOiEed22G/olKwEhPxTlR4Y3aMETA4WeiwvBeygEs97mu80ll
	BAOHeW5RbR7HlgMRHPVQHieD8es4F7hqS7GP7uL484Zae3PuYQTqY58ugK4e5spF7jVmxmaa4gZ
	KijFYnvXiCQEEKJImVta0dCsOFlQhmdLzCqs2WQA==
X-Gm-Gg: AZFdTZe2sf3ipqLWep+DG/Vl7JMS6zmDi6G5EXe+jmrb5T3ck/SOsc6itSw56IuYElW
	3dV3Zz0CiAHLWWmtUpM2pDEAvE87T/Zgcdsqo+jvCg/8FnXeDXDXU8kOOd6a4abMHUkX89DImnf
	XnDAl/PUIHd3rmcxBzicdrkjYS9r+fSRMLATovT5JAv7lvAfxITK7hiOoR0TSpyMnqBsr0
X-Received: by 2002:a2e:b888:0:b0:3ac:fd58:5e7b with SMTP id 38308e7fff4ca-3bba66b310cmr6682351fa.22.1797527632494;
        Thu, 17 Dec 2026 09:13:52 -0800 (PST)
X-Received: by 2002:a2e:b888:0:b0:3ac:fd58:5e7b with SMTP id
 38308e7fff4ca-3bba66b310cmt8175181fa.22.1797527630540; Thu, 17 Dec 2026
 09:13:50 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
In-Reply-To: <20261215-scsi-debug-devsel-v1-1-fa6c49022506@redhat.com>
From: Paul Evans <pevans@redhat.com>
Date: Thu, 17 Dec 2026 17:13:38 +0000
X-Gm-Features: Aa3M54rCvjY_KoeUBadlZzw8tgG73gTOGtPVeY6WS2i-9cWkUiz5IfDEquuqwsI
Message-ID: <CAC1fq3vnye0DU7m-PqcdDNEamdnDwQiNqgR2dVHKBT-T55GBzA@mail.gmail.com>
Subject: Re: [PATCH] scsi: scsi_debug: Check the device type for
 single-definition opcodes
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, =?UTF-8?Q?Kai_M=C3=A4kisara?= <Kai.Makisara@kolumbus.fi>, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this patch. Zhao Gongyi posted the same check earlier, and
it is being reworked in that thread to also make LOG SENSE and WRITE
BUFFER valid for tapes, which this patch would have rejected:

https://lore.kernel.org/r/70dbe66e8a2ccee42853099e414aa8072636b47a.camel@redhat.com

Paul
