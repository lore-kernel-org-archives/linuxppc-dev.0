Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0981E606A338
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSXRY81V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfl9b6rnmz3bxH;
	Thu, 03 Dec 2026 04:29:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796232547;
	cv=none; b=Z4S+FegBOt718anPMV3w53+FYl7WcLicCFM3F8NS9d7RfPr3N6DXiTB5q78ehC2JjMOMaTJpTS+/huWWo/zZ5qPjpRvqvLL4AFnIV5OIdDP/Dc3fVzNxHe07xj5jExuPWzcQ6X3ceHb0+LYyv3iXI9FY/45mLX4Je3MUlS86qnodwcTuEB2PoknCi+Wf9nu/pj7ioPXqKZHtRFn7n1aG4wz6uSYc5+Xhx+/aBN/Ueuq3qIu4yY/sv9QNO+KPD5h1zGSd/oNhmCWf1ePd517/QLZnFoArp/H5AtNvYi1v2b6fkZ3aMsi7D/RVsH2a6QllPCbc9vZu/BveQMbCfJs7SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796232547; c=relaxed/relaxed;
	bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=VQWNrVYQiaRD3woxs6YROkLRF+JAvJ1l5v/tJuWMHgHIm1txje2cmyflwRcKRdhl7/m+3Nk3i93Sqay+VtEImf4Vx6EP3bt4JOKjnzQom/koErRupWb1xx/jDRPrMSf166pSF4UurtRJUlZghAgKFCVmOvQHFg2927Nh/sBYySFb/z1woTyszUS8hi0bq6+ZKfYCG4eCIEMk2k8ou2QP2aFTI1dBRiWt9y3Fe5GphD+Jn45cLJ+vaxJdqA/G11n8ODdAdISENOV2b/XwXBo+lg7Ai7AOgPYYi4OVkbR3L/JPWhgu/0YVf7IB7Dwwhv5OvsrYUaydJbcZMwRrU4+ZTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSXRY81V; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSXRY81V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com [IPv6:2a00:1450:4864:20::329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfl9Y5ZVlz3bs0
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:29:04 +1100 (AEDT)
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso135947965e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=QSXRY81VIHe1Zcptt6H9l1JU0QyUDYRXlhzK3GTi7bBXm0ylakeTcfsDi9xJ7dw4Uw
         JNQlCTGsuKwNdyeIupwA4IvhErzszgScqyfbuA2HKh0KRp3py5lpfvlUcA0bmSmd4aJS
         2+7Y6pylIOXvB9ekaDD931yOB4DkU+q571bytdCxPXsJgCI8vFOsEMeLMnajkai2yw4D
         bojhp/O8suh+sVyxjVXx0CudG0aUX31Qfr3PmHm2hZ+VbNcBE7KyXnrFJ1AYmgbZPJJ6
         QQQwHRMoJJ97X/teWMij316xPBc80XBKTj7l2JwhuH58t07JeXRnrN/BqKE9NmuSAD7I
         uhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=h1IH9oILiykN+xOVa35vfHwgrQaRL14kkHylArkFfDVEo3a+0OVpqEdfT1tossblAY
         KbZJ9Ad4ieGsXVSN2RgOzIIxMI3MUuRcRFv/JzI5vnuczLrgsfXtgeEOjt9mVw/jATim
         HyhLhYQXw/tb2Lu69oIrexvcAg7Us6mEqqxhMamC/B6dF89YF5kZgM6OBc1HQ7vo0CJa
         Txz9eJGbSUUIJtspAaXVE1GDXZ0LMi89zzz9W2rz+8FtUL5FE77VF500QakxggUD9sZC
         QdDAFn5O4Ye4Ef91VJOBAEuSuKATNr8GmmhO572gPdsrRIkADe8OH9cc4hhy6wQDI+IK
         ukGg==
X-Forwarded-Encrypted: i=1; AL+hErF9jRtNTTNqzzCC2kEXH+J6IPk3ICKjTCInhBEDgShNV2Y/CN5+LL21uLnTnmUuzDpUagoW2nJjSQmICc4=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/gZJU3uNljoV1eb+uwDK8fM7UuUPFrnEWHqx87btGMREfogT1s
	3ysNJtgtthHrQd0IC8bjRmgfs0Zy/zCPcEyOSgLvx/vL4TrkNm0kX82z
X-Gm-Gg: AZFdTZe6gjlNp5QnVTrjioJWVEpgDTyqRdoMzkSHKkGdEfteUd+oWjQWybzwpS704D1
	EmziAc+xV3A714Q3TryR4nPeMz6TeCfIz+yRtTz1gzjYVJXR1tjNV2SZr2Y7HtIsazi9DmXDk/7
	Pc/N10cS1pUlwzH1QIgMUvTnECxHLaMhAVbtNmGEDipS1dCagWx9+ZznMqs72BHrG1PToJmq62V
	GqVMDs9rppCp9RI/hEDSiMUwHR3l8it+y3xz9Y9aq2fKYpHaQaYadZXuPzvI6l9Au7DwACgGMpb
	T5rsUOzHseJAU4EU8ai1Ia4TjBd6SOkPSH+YFcsgg9U7DU4JfU3dPwisIGnjIHEM4k6H+SPBF3e
	fCJBlBKd8IPelHO9H/VQq+WA6EXpWSWWc4+V65M/fnoOeugmMXZdmkXLeelkPmq5Sid4luob6Ef
	r+Ktjyvn3PME3HeEIc4zCyRP4zB1wq7Jqj+U5rcjYO4Ohpxc4uOt6qAvixJn5C16xCvVg0HVnE0
	vPHWXssDHWEILQu3LoGh/KiQt0jqENimiqzIUqT8Qn5+1b5eUfHRdrnTNpfZnXvHsfiVX9rZuvt
	zDtWzKlbDkQsFQSCCdydKiy5dWto/jfnW18lfUhydDFJjhW8rskA6ScmeYZJ5nb2
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 


