Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03E4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfdxd1cx8z2yDD;
	Thu, 03 Dec 2026 00:33:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.10
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796218405;
	cv=none; b=FbONqfip/prd+qBprxROoYXgsRFhPvdqMzCedB9Kx/ntdyO7kw1RSFW1aal3aqV0y0rGcKIPrRP53PwPO6tF6wv7/keZWx55t1Av5Hs1BA+fqXGrHa1eojh322vg6+qAjcqJBk5Ll4oztJgb2UOARqbchnLDEb4s7/c5DU9caIc3Rcs3DyAvOMb6ovrT4X7gPOOIiAhP+aY/OWV/ttYuCKMTGmsXR9WToOaHUa4oquSxpSY+8QlKAb0zeMii9hv0zADzRO/EuA7tsyIc6/JF/n8FcUCTya6cinFBh+mS8QMtSoRFMfWBfZJIytCTJ/P/zRAq6u7aYwXj9J3F/TiUtA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796218405; c=relaxed/relaxed;
	bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RuIBjho6bmOBSHk0WCpwaepVx7Vqx0E08dRCVgJVSQVoElY7NLKBOBvhPoMayCKuAnlT50I8e8MmLLKzDiw4Ve6cApqg2VuIl02LRvmtUojQ1vzDEqfaauS88BEhpOl7niGefRGGRuRInkG6+kfeQVMyrvycssLOF1cz7DOO28sSfdzUD52se6V2AvEf2RVtRRiTKJsKWaXc/avn203WONAVAdFMxJPtMJXjXjc2TTIntg06NxMk2cBr1JhrJxgKjdf8iD81dulrVpHOK4zY7y6O+6xuS3cGwgc/oc8FP7UlEtmuELNQV2SlyKM4ZI8nKZycQOSiiyR2WowZPstsWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD; dkim-atps=neutral; spf=pass (client-ip=216.40.44.10; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=s9+loznD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.10; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfdxb0Qyfz2yD3
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:33:21 +1100 (AEDT)
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0CD5D12032B;
	Wed,  2 Dec 2026 13:33:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 744D620011;
	Wed,  2 Dec 2026 13:33:00 +0000 (UTC)
Date: Wed, 2 Dec 2026 08:32:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202083259.6a20484c@gandalf.local.home>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Queue-Id: 744D620011
X-Stat-Signature: wzugs7xuad5kfzjkauh7wfc94fk64ioe
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19MRORN6/8+1a4i4bqG8fwkcD3Xf0wZPEw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=WeM1VafyU081F26uQua432FKgi3xVR7OO1ip5I2sLf4=; b=s9+loznDyGSJ9jaNFlatjjsk4X99OuMMP6j4/NUNAqYSoYAvLTmTbjavJu/QbqaLTmiKz5dXbyVBM+WcK1qEpOy8SYcQmdCeRwYG2CnQRGs6CknrmIzpb6VgMp2qm9NKVMKQZGPdmrNW+2/pdTlEwMF5RaEAOsB5yA13TSXSuMs=
X-HE-Tag: 1796218380-486511
X-HE-Meta: U2FsdGVkX1+mbVAGsuSbuB06S6ngxVQulKjCKCWIPlVBs0cDG38L9kzvXJaw12Qa5x+nqtumE00qPr35US20Xi9Fm72HsobkBMSUudPBic2t5cMrDBDDNr1X2nJb26PFtEvREJtZD5f5lYZEnRmlZ9JtVsOHNHjt2HQ9f0U9wSmHjxNhuVEqLSXMrwS1ckMYno/8VIs8JIMDk4wdL/sLx9Y8N/wdXy54q8UpAkcrtcsqR19uSJ2wEgIuu+NeJJucGMkZT1b3TFIo99qsKKE+cThxwmNJ/m8h1YFqmHbltlywUlhafVRQZz7UkMkrF+nDOZA/JeA84DOIsWAtJTFkVP2ON4YuN42y
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 02:39:14 +0000
James Houghton <jthoughton@google.com> wrote:

>  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> -		if ((unsigned long)str_val < TASK_SIZE)
> -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> -		else
> +		if ((unsigned long)str_val < TASK_SIZE) {
> +			/*
> +			 * Synthetic events may fire in any context, including
> +			 * kernel threads, which have no user memory to read.
> +			 */
> +			if (unlikely(!current->mm))
> +				ret = -EFAULT;
> +			else
> +				ret = strncpy_from_user_nofault(str_field,
> +						(const void __user *)str_val,
> +						STR_VAR_LEN_MAX);
> +		} else
>  #endif

Instead of adding all these crazy checks, and then we need to play
whack-a-mole when we add a new one that triggers the warning, can't you add
a helper function for this?

	strncpy_from_user_trace_nofault()?

Where it can be used by places that do not care if there's an current->mm or not.

If you are reading user space for tracing purposes, it may be done from a
kernel thread too, and that's not a bug. It should simply return -EFAULT.

-- Steve

