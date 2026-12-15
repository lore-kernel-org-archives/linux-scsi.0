Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377137;
	b=vcV5T9L2rmMfXbmw61vzlE57PAMvH7FMfGjx+arFjyuZqhhCnvzwYzVLMzjDbHJ9ZuLm
	 I7gN4tj74ayafXrpfRaIMlSXiZCcpyLSrPNBAt0gR+mmvaU0w4wl4M9SpynC9zKhOIDFm
	 DUPDvpPe7bK9qsO5qAB20mPGTz+Lulae7fAXAcxX0we/9YQoIxX8RzMH1Ugg05YsFtTho
	 lujjF3zp0+uVkyWs4mX92EvCWhwYUffllx1XNHH0b0p+iH8BVsOMsPVNTi/2fKq8Ill4B
	 pmL67HllC3RW4oGe4yqaJv5nO9OeQOkKMSKXqtM/1UVyQ4ls8RBgFyBTIMCXUrAev8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:
	 Cc:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=;
	b=GI9sXTwdztFUUETArWkUSM0+Ep8JBbvFvdrq2/wcNVYj/pJJ/XEt0CNpDMAXsVM4Nypu
	 DGoM3VgHiZGBR3BT1Ru043mLMEtAelLF1U6BetbIjr+BP9wBPq0cthOB3m+N+a/2kNDfc
	 DevIJhel01BBnHhYTjrTQo2DGFBNlyvy+5dKNp8FdG2QI5i+Ken8yQdrSQzSoEWrVabPO
	 crQs95Qg9ZsdYK+6sW0JzsqlGcRgqA9Op+2s7hOZULSVtHmRGvCl4QwlCzilqV7WDGngg
	 hP06BwWjKg1/I2ZpVsFjtaKKYsG+BXOu53Zi8FBc0oJd8F2palA0LG7Q7ijOFy92VHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="JC4/vVgb";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC42606A31F;
	Tue, 15 Dec 2026 23:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JC4/vVgb
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jptSv6FZLz1XLX6n;
	Tue, 15 Dec 2026 23:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:subject
	:subject:from:from:content-language:user-agent:mime-version:date
	:date:message-id:received:received; s=mr01; t=1797377129; x=
	1799969130; bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=; b=J
	C4/vVgbf2qsSL6fWKWKCWUYSU+U0GyUoCBF2yIxgEkTmUSJ4cuCBknrnVxLyJB0l
	Ehjc4IA9VHS+ny6qmkJCvyiElWINvaIhZCEHuiiuwpn99KdDKCSWR5lG9ZwBlKHg
	rf+5bZRpPCRrEy6T8qFxLaYMvTqb6nyyCGBHHVEDahOIz6xKUhzlV/Rg24/uSyZJ
	7Sl4m28pELG0r0LFNjfOYF4ytgAKV9zH8d6AM8Ous/aaiWGaF90RSO2rxLHdbnbP
	iwDI4JYObzHdnp/Crsssi5Sh1FsyDVRE749zKhV3DjWThO4w1uU+wChGzV38Iy6k
	lpx3EsdMJWKEwPcyutFZA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id C2Igkf9o3_2s; Tue, 15 Dec 2026 23:25:29 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:572e:9480:39b:1543] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jptSn07yVz1XMYJp;
	Tue, 15 Dec 2026 23:25:28 +0000 (UTC)
Message-ID: <3666576e-e12f-4811-8ebe-8c501691d463@acm.org>
Date: Tue, 15 Dec 2026 15:25:28 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-ide@vger.kernel.org, linux-nvme@lists.infradead.org,
 llvm@lists.linux.dev, Marco Elver <elver@google.com>,
 Peter Zijlstra <peterz@infradead.org>
From: Bart Van Assche <bvanassche@acm.org>
Subject: [LSF/MM/BPF TOPIC] Advancing compile-time thread-safety analysis
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

During the Linux 7.0 merge window compiler-based context and locking
analysis was merged into Linus' master branch [1, 2]. That series
replaced the Sparse context tracking with Clang's more advanced 
capability analysis. In addition to the existing __acquires(),
__releases() and __must_hold() annotations, __cond_acquires() has been
improved significantly and __guarded_by() has been introduced to support
capability analysis. Since my 2026 LSF/MM/BPF topic on this subject [3],
adoption has grown from 7 Makefiles to more than 70, including block/,
drivers/scsi/, drivers/ata/, drivers/nvme/host/, drivers/ufs/, and fs/ext2/.

While Clang's capability analysis has already proven useful for
finding locking bugs at compile time, experience with enabling it
across more subsystems has revealed that several features considered
essential by the Linux kernel community are still missing from Clang's
thread-safety analysis. These features are:
    * Annotating functions that return an ERR_PTR() value. ERR_PTR() error
      values fall in the range [(unsigned long)-MAX_ERRNO, (unsigned 
long)-1].
      This is not yet supported by Clang. Today Clang only supports two 
sets of
      return values for conditional locking functions: zero and not zero.
    * Supporting idiomatic return value checks such as
      `if (mutex_lock_interruptible(&lock) < 0)` without having to
      rewrite existing callers to test `!= 0`.
    * Verifying that the implementation of a function annotated with
      __cond_acquires() or __cond_acquires_shared() is consistent with
      its annotation. Even with the latest development version of Clang,
      annotating a function with __cond_acquires*() suppresses analysis of
      the function body, just like when adding the __context_unsafe()
      annotation.
    * Expressing that a function requires that at least one of a set of
      synchronization objects is held. Since Clang 23, __guarded_by() 
accepts
      multiple arguments for variables.
      Reads require holding at least one listed lock (shared or exclusive),
      while writes require holding all listed locks exclusively. By 
contrast,
      __must_hold(...) and __must_hold_shared(...) already accept multiple
      arguments on functions with AND semantics; what is missing for 
functions
      is OR (disjunctive) semantics.

To support the first three use cases, I am proposing to (a) modify Clang
and (b) add support for two new thread-safety attributes and the 
return_range
attribute in Clang. A Clang prototype that verifies the consistency of
conditional locking code with conditional locking annotations is 
available in
[4]. Additionally, I'm proposing to add the following Clang attributes:

* try_acquire_capability_range(first, last, cap, ...) and
     try_acquire_shared_capability_range(first, last, cap, ...)
   Declare that the listed capability or capabilities are acquired
   exclusively or shared if and only if the function's return value lies
   in the closed range [first, last]. For example functions that return
   an ERR_PTR() value can use [0, (unsigned long)-MAX_ERRNO - 1] so callers
   checking IS_ERR() are analyzed accurately. Functions
   returning non-negative values on success and -errno on failure can use
   [0, INT_MAX].
* return_range(first, last)
   Declare that a function's integer or pointer return value is always 
in the
   closed range [first, last]. For example, combining 
return_range(INT_MIN, 0)
   with try_acquire_capability_range(0, 0, lock) on
   mutex_lock_interruptible() tells the analyzer that positive return
   values are impossible, so both `if (ret < 0)` and `if (ret != 0)`
   work without modifying callers. A range cannot express that
   mutex_lock_interruptible() only returns 0 or -EINTR, so callers that
   test `ret == -EINTR` still have to be converted.

During the session I would like to discuss:

* The design and semantics of try_acquire_capability_range,
   try_acquire_shared_capability_range, return_range, and a syntax for
   expressing that a function requires holding at least one of a set
   of synchronization objects.
* Next steps toward broader adoption across storage, filesystems,
   memory management, and eventually tree-wide checking.
* Whether or not to introduce support for OR (disjunctive) semantics for
   annotating functions.

Linux kernel code annotated with try_acquire_capability_range*
annotations is available in [5] (return_range() annotations have not yet
been added).

Thanks,

Bart.

References:
[1] Marco Elver, [PATCH v5 00/36] Compiler-Based Context- and
     Locking-Analysis, LKML, 2025-12-19
  
(https://lore.kernel.org/lkml/20251219154418.3592607-1-elver@google.com/).
[2] Jonathan Corbet, Capability analysis for the kernel, LWN.net, 2025-03-10
     (https://lwn.net/Articles/1012990/).
[3] Bart Van Assche, [LSF/MM/BPF TOPIC] Compile-time thread-safety analysis
     for C code, 2026-02-27
  
(https://lore.kernel.org/linux-block/d132a95f-8a24-4cea-b09f-68db804c137b@acm.org/).
[4] [clang][ThreadSafety] Add try_acquire_capability_range, trylock body
     verification, and return_range
     (https://github.com/llvm/llvm-project/pull/250738)
[5] Bart Van Assche, Linux kernel annotated with thread-safety attributes,
     November 2026 (https://github.com/bvanassche/linux/tree/thread-safety).
