Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990827;
	b=Ik+zQ6oiZr8hWST/WP2hGzryWA4PhV9lfo2MITSs56FjJE7M3dKjTG+b1nmVALSZWQrW
	 qcqaF+03BMuN8mNQCx7pw4Sw0UKy385PvHF5+He2TNhRoZihjEuw05D4ZqhWdqMYNJmIQ
	 viz3mJjGd4VC5VJNokq7LQdQBpY0bcXrTjh9zQFY7Nf+2zd8IduqU2Tl+kVZxH16thLZj
	 4wwR1pPr5V2lP9I/9rExPNbQ5NmSe5utAZyNKwAzdtTmNqbMqPeU0v+vzUnQZac13is85
	 MhlYDbtBAxhT2qJQEK+T8MOk8o24uX3REf51mxVS/lURa+kXyqUHhEnx/HXWCyme3FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
	b=t2tYZafPIyaEdAm1sE/cPY0Z1vIpHXVjpzxPCWTPqe3ZdGPEd1Zubv9V1XFAVLFV0Jbs
	 OKK19qiRzN5KYQ33R+wWHsZ5rXd5nAMtfBk9Q7YolsEQwvkKTxnIBO6IM+iyA7sEDVqU9
	 z66+gTnXYNU9EjV4nUoNRf9fKd+sUNsqweuE7QHqJyURvXQmWPvehrQUDmEXClmE1dCEM
	 eVnaveXER6/NRckROpmd6KVLD1Qq0oGXtoOVSnoat30gykY18acR9qnKdkpRqfS721ER6
	 Pm0Yk+MIouv+0IRQqVZt4vZpEOFFFGzrVxEZVjWHDwIdG9JPmpekBGOtEAoqRBs1rcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoRcJfsf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F71606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 01:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoRcJfsf
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so22364a12.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 17:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990825; cv=none;
        d=google.com; s=arc-20260327;
        b=B8lqUQCoIy3CxduFml058KkUr99vFGT5+gwH7glpA46uzL4Vzxu2JEmcd4FNScYB9s
         tDdquFvVCuIqIgyQUnlN0N7pgDtclh3loylP5IJZJGCEytJ1e7f0YLM3UlsX8mwpZ0Fj
         lFYBa3/Ydxt8FSbikEitOKXTfO0/3Edms2i6xZIg5izQuiT0skrrgSl8dXTcZZc2m8nh
         uKZUcun6507CsoOUq/jSTb8JsXSpW9BFMbvURB+j50Ekgmgc8zfwwcVzUOj42Y0pkWFM
         9n9FgQTxkoJmDTWmC/+JdGuSf4OX2B8L/fg2sdcq2XXCHW6EBLmMMxKAKfhyf28RdWFd
         2H0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=f2gNTv78eCDR5Fs0soio3Bc17X9yw55YWyCzLmZtYFGlcCO2t6DCYROw3CPSBXRdTO
         AR4JW74AjNXjyGTEA0TagkfXp0YLawvhOkyyojQBHhl0gcnJuuJJM6nMpOGpic17zoBF
         kgqyCEKDuIL8B+YwiEjg2vHvFRCnzW9R9/HTVEtGaBd0WVsy99iKXwklKSGzHBCJzDtE
         g8h9dK59KuusmS5bXb3jrR1y8p0fuA6CrhYJifkVZdvpPvuIbkW6aZTXElexV+XVSbBQ
         qqryhark7kCQ7ukoLrj1L30NuUggDjvzDM58oKUXz+VBf2bL0D6cc4dA5UxVCE59N2fp
         5TWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990825; x=1798595625; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        b=NoRcJfsf8hsFhqyYxX5+dlksxf6YgcKA8fO1+zI6bKGv3qK1iQJUvEEci1JYQc8yIP
         ZEO8sB23WxAs+Fbhc5+RZbuM4Pcmr3JgfUHaD7dgxNPwD7/WOtZY5RoTTZB4RPkoesqK
         F5w+O2fCzRc742FxT3gyfDDjqsf3qyIfNH8V0HBqMqlnwS8Kuli6dl5BDbBA/FW/7ZUR
         qKpBzdmqvfFnSVgD/hAjLc+6d4a34fmjrzYD5yfxzMQQN2luPuH5lLlojdE1iCEnYkov
         zcWD+fqmbeE77IOx3JVziTVIjqGEiEmWdhAjWwIuSxZqL8u9XAtuu0n11BML9jCLAMEL
         CiTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990825; x=1798595625;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        b=1es0ONs+5YQwVAQbdc5k6y0gA0Ycc89UU1ZJJ3ggPrXz8uCAKZIiVh9RXa8qF/CAHY
         WSD+q69GdTFuqwEK1wrz2fECSeLeptPyWLG0ho255AlJXUjI1w+8Z7yKOMwgha4wi85p
         /Gejr3nF4QazmCMW8m3w05Vuj/FAIQ3REcluXPLYr0616GaO8+jVCCQv+iHzXTWlBC2T
         VhKydMp/nK4kl15l9QBODQLE+jhYDZOgCTPwXTWGZNibi3lZRm1ZnrpQLR0UzToACzYN
         RpiuTGJRoU9IxHvJN+iLxZQuZZbhfJDNWQeirHyL/xfvVfDhcZOQp5+hsR1b3difL3ux
         YG5Q==
X-Gm-Message-State: AB4q+uEAoxpDbou/J8ZPui7EojrDaTHkF7VKsUQUXiZriZPQGplZQwfZ
	NY6Ycu0L0K6DyZLY9GvemE0X3fvdAHyyUgBhYRhwtmPjHuzYbyr5I0BkERsgVr85IOung4w90OH
	2NMrqFVApPeDpmWL6kXdtEMY5aoGabBcytjtJf6nO
X-Gm-Gg: AZFdTZdItHULe6HVVsfXxdeKF0xTPPw2CVcaj+Z2IxSrPOqYuYWmf0n1ONx323ra6Bj
	wit4KLjerE08eL2iUUj3dpnWXdJrPTaJXQCHIjAuIVSGq/hQf6JjjT1BKiyxlqX6Z1vXO5ku40R
	/k0CoVH1AJHut4lwGeET/fbQLKbhO9gMcoTmXMHJT0IQ9VXKHCofu4npIjpomN5zesXQuLBLEqk
	LqI8XMJDTISw02lTdiFb3Bcr1NqG5RUcvitBKu2w30ZQLH4P3S39QznKVVWsoyFap5lBbAmwp7z
	A24dfejVHl5o6Z/UNxDCleeudLOnhiDYMRFU0hMM8m689Pft/EMEjtZXfXBwtXsi1DRgXhn18ZO
	Jnp2SvYlqeWnZyYvGsOhZk/Y40oCWB4yzdZNKUGO59jatW3HSb3VlyCBDDtM=
X-Received: by 2002:a05:6402:1ecd:b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6d290bd2f1bmr114573a12.5.1797990825184; Tue, 22 Dec 2026
 17:53:45 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-6-powenkao@google.com>
 <sashiko-outbox-284264@kernel.org>
In-Reply-To: <sashiko-outbox-284264@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:53:33 +0800
X-Gm-Features: Aa3M54peVx_Zc1mP3Z8Bm6yZv5poD6D_QLIBZeJQV3RhkOR7V1-ZtS2FoDRORiw
Message-ID: <CA+=0d2bYPhL6+XKm6OxHuCdBr5W_nq6xxmH8h6YjMTvEm0wAKw@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] scsi: ufs: core: Fix clock gating suspend hold accounting
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:33:43 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> As reported by Bart Van Assche on v1 [1], can this lockless
> pm_runtime_status_suspended() check drop the clock-gating suspend hold while
> a concurrent __ufshcd_wl_resume() is still running?
> [...]
> This is resolved later in the series by commits "scsi: ufs: core: Disable
> W-LUN runtime PM during error handling" and "scsi: ufs: core: Activate
> suspended devices in PM error recovery", but leaves a window for bisection
> and standalone stable backports.

Closed at series end by Patches 7 and 8, which disable W-LUN runtime PM
during EH and remove this check. Will check
wlun_dev->power.runtime_status == RPM_ACTIVE under wlun_dev->power.lock
in v3 for standalone backports.
