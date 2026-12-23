Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990022;
	b=4MN1Jf7WZpB1kjAHa+t+O0T0Sr5pHpuOOwWTVbvwDqeEF6Pyx4sjb+QQJv1rDASEtys8
	 2z9bA4WCiObkl7ATMV9WzlSEPYcE27z5ytjxqC3udi5yN1EXQPARlWj9DzaQ3UpXFWT+i
	 Mw6e89ju9LPrwKazK7khc+ozUdmXUvzKyTWDBPudYkPy1elmsmKGql5Z5Bel8clBGqG6V
	 zZic5mSEcHn8jUvuSaOVTXns7Fc9E/0URm7MjUaaOO1tWxTYymaYuPK6+B+FGwhhImeox
	 9d8uL1/fuxfBI8QLvH6x0VJVovt3btXLwQQXhkXP4ucKNm1ZXGrDC/XsncQvvMbqADw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
	b=NLQVcw5CLBuLLVZStHLbc2XSXs9ud/s0dYTlESWZ2p/0XVbZRSZf7/9KjEsNET5w/HDc
	 qxG10/dtOK/02PQjOYRKcf7DqazqJiLN5Qn2VDZkSMh6RakgZD3PaAQajSzqWoMWJOv9Y
	 BB2K1/RqagsrLOfmHSr/znhGTCh7Y0Qi0maL4rj+lIhGy4wa5sQlYPmYoszaqG1ZCsSkS
	 lFwHI77fEvkTvJzuo6aUGXv465Hqqc5umvpwjJeDai9z7K1eh081IFWRxslhoPOfEPoK2
	 6f6mjj0HBwdZDoTQ4fWn0yeQMBLbfnnXUefzwe9W5wIKgb+omTrjrxuBBcaEaaBh0aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mm81b9OU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AE6606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 01:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07AE6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mm81b9OU
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so22284a12.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 17:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990020; cv=none;
        d=google.com; s=arc-20260327;
        b=SJj796H08zXW680N6KKmnIbCh1Q0Vo/c0u/n4U/BGZMHBMlkjlSxITZIP8ra7+3sbJ
         2HshQa8QNMcz9nzzrmytQtSBIlx6DKsUYCs1bRFMjUgRbbsau2+bvCj2jHR3QX1VKYcT
         XoMenE8r24KimwMp7VIuebcsB04goqgoIuKq1yc06r+cJB0KXIt9y8hUN/xEpo6CNzuo
         SIc5lk5vquhk+EOCH8AbJJgbx8McR9FN1uAZcYOF30Im/92tSrpdSR9Eu70vP+8VIzO8
         vzdgGCLsQ3Jbjj9YrEJ+bpiXzNtUVsUvp6sXm9o2lmS5oJ3NG0PbkQSaxwbLvX30NXaz
         y/ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=kdPcM1EiNkzdAN/aqbPRS3JW//7pTIf7TvnRtmZQEV2OSG/88uDHvaxxRgi0K041Pl
         Edcjh2P7WlCUUOWj9SN5HyCo+grEl90t31XLeXnkn6Xq0qWvo9CzuBA1XhOkee4E6/wU
         eYq8keoxRSK5lRh58IfMaPqj16Xn08kMykcwxin2/H6GC9k3d9vBGyEpv1y2LqyFAAW5
         riI8wVVpb35MpdctpWB1JSA3TQRchRRad35WQ/6+dmexOtvXVSbcNOpIRPxs8McdQgwO
         DXjsptln2qMAhXYaT+zHQbZiRYk1zaYG3mFo4deHsbFktVKv90EPvSfTW+a6uZIzFuq8
         5KWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990020; x=1798594820; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        b=Mm81b9OUehWD+FIadBInT+RJDKc1kg4+oR98KnHSV1cEdtzifX5tNaYngkUqm7J/m+
         PH9uSStc0vCQBEwZwWEjTVETHWEFmAidNYgb1onxuhc9oY6TLrAIOD6dHIK/rYBqRRS2
         B8CyyUt+q1SRHtJSSLvnXccYewkOF3TWzLELzdnHABkDI06L4nvVJ1FL/1Mkdfli/3TK
         fyZrmfm0JHiIi0Tqa01gFFdw5w/vWWTrHvLMrOgUsjRK9NFD4zeWvqVqODglylcQ1UVE
         HCK6l07BD9ka/B5i/RIgt+eOcIiNBCoulbHmXy+pJvHQFGDWF1NaP3NOIA00wUuFS5Rh
         L9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990020; x=1798594820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        b=FX5K4z+24ja0l3x5Gl1He3QGTH1qOMMfOMFFQ60Hn7xLQDoSdCtm9FHp3g3c9iAh7w
         bHrIs2bjgLLbqJeWRYHP49ald/qLvh2a1EmYXDfQfEtAqYTkNuQwqux0IVearIPfu2Ge
         B7hK+1G4d/jXsks7SCYrt6AvErT9BplcYxdVvllU82wDKZMXrxBZ4jOKKrdBEivYzAN0
         55V5hiO1B6rvlJVi83AUSgkwSBGR7lDzywwan5B3BzrtxEAFsXRjZZY94w0juouo6/OM
         VtQplHjkRodn/t6kHaLXkQ1AD2hsoKXo0lp9tb6X45xM9+RD61XaTET+C7hknincAetW
         ltgQ==
X-Gm-Message-State: AB4q+uGt/88jvdIrWruKC7RnplYIF97vwrAeTrjTQkfxq3JXgdNLKRrd
	ejhOtF/xc6wgyQwr+yU62Nh9KkoWouxz5tbyPtIXANQu922SBv0zF2klDGFxhm6JiqPsAD0rXXx
	ZOq+GEehr0omhSiaA5aEMedwFZsOU56QoqALAbDbwmBJq5BEWw3EnmgK/l9A=
X-Gm-Gg: AZFdTZcfjA6Jk1xrblTlmVjXHdOo/YJgoSPoJ923+vTWLIHnwjKs/DF7YOcX4Z67c5n
	x50L2yWnPAkhNnVtoEXDIH15kFfPr6YQq+W7KtDDwiQ3lnBFoivC4LyPAx/WEdpdoGWE1as8849
	dy9/ogYFwrRO2yeBKTwanRE1D6wg+zT29L8KQz5ryM9t0b/5ekNnYnQQDyIFGrMdZBWErioS8Xd
	x5+XZSGh0akTV2ew+1rCQhsxdb1ibaU+daRg8ekBN4IwyRQ9/jKEr7fNtRtcvnJsOEuBwoVEU7t
	LI/pomkMCOLv8WtMfGNkncho3XDz15HWHXwPSwENyI2CCUas6OMzEcRr2jvGivmTDcUpuDpJR/m
	n6HByMAlxRjE0+0XPaqa49gV0iYhYLcVMZtkvB5mjqgOsiSAQ6IPKfXLYcA==
X-Received: by 2002:a05:6402:901:b0:6cf:48bb:ca93 with SMTP id
 4fb4d7f45d1cf-6d2910b3b7dmr79322a12.8.1797990019976; Tue, 22 Dec 2026
 17:40:19 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-9-powenkao@google.com>
 <sashiko-outbox-284299@kernel.org>
In-Reply-To: <sashiko-outbox-284299@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:40:08 +0800
X-Gm-Features: Aa3M54pZLUZowAo5jTKtDxomzhMKYMOsjJUhLZkuu2WiK0jwTPWwQW2wrP2Fuzc
Message-ID: <CA+=0d2aRXj_Fd3eTwh3UF0v5X3yxWk4ken23NiX-RauvQffv0A@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] scsi: ufs: core: Activate suspended devices in PM
 error recovery
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:46:25 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling pm_runtime_set_active(hba->dev) on a suspended HBA leave its
> genpd and host-variant runtime PM state out of sync?

Pre-existing issue (since commit c72e79c0ad2b); this patch does not worsen
it. Before commit eef1d74bf88f, a failed hba->dev runtime resume set
runtime_error and ufshcd_recover_pm_error() already recovered it with
pm_runtime_set_active(hba->dev).
