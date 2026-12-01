Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF0D606A339
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 13:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=U8rH/mha
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf29P48jkz3cWR;
	Wed, 02 Dec 2026 00:41:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796132489;
	cv=none; b=HtJ2ORk3PW2PS+EsQv3d/NnXYSMUbM3MP+1B5h20hl8zlasYwJ5k7thQW7W6cMo3Jr1CITc+nZv9ME1HCKXTPY5SeqjvWWcIqaes6NSN7euvUeer2azPry3VGKXTXdMPbu2D32rd/UyePI61wmjugDrBxPtMrnc9nJAIMR6+aYgS1UJUNx5/879ugWQJhiTAAKUyObPMyvp8aAHlxWrnb8/7Hb2DL9/j0/GQkFCppWe6CB0LBb8j668trDmIxAcNiAtr3nbIcMWRqd0N06Qy1nutwQahHnfQ31CHaNOanBEl0dbfF2v/wq1q4LT5ErbrpXs6ucYePvnh2Q+6ZJYdUw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796132489; c=relaxed/relaxed;
	bh=t3J6IPELVyiDEBXxC5ZOznVnpTKelL23GXNEbHiZKnM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=O97XUdR6V0I2doJtbsh+lkGr5BefniOCAWMYCAQ1FTwCXwTAQmWCD/wijx7f32GWkNN+G7TxdLF/ooW1FCewZzEXG1cvGXdwZOksDTxF8PqA2u1GI4u+QHkV3nfOxBYrnXe2cNZfuEjnNsKe9TD9UnVNO3l5wvS+ckQZfy/ExjnsNO6pxGcRMbZEHNtO3ixReo7oqnpm57JgGwq3iZTQqB6219yQlpryFxVJJDKS0DocGkWTNlhwVj7fbfqRFQULASwVh3t6pj7TVQuCb8ferVCkOLAaW5UXdmsYaS4hMh2hYpV2vb+JFnRazVYxpC7efCAq8FgY8IH71wsCl0bu+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it; dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=U8rH/mha; dkim-atps=neutral; spf=pass (client-ip=130.136.161.50; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org) smtp.mailfrom=cs.unibo.it
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=U8rH/mha;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cs.unibo.it (client-ip=130.136.161.50; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org)
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf29L1FbRz3bmM
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 00:41:23 +1100 (AEDT)
Received: from cs.unibo.it (host0.studiodavoli.it [109.234.61.1])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id 3D7711C006E;
	Tue,  1 Dec 2026 14:41:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796132475;
	bh=LqvTKvLq5GlTZ8EN0xeQYUootEyJ00K5AoYI4ZtJVIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=U8rH/mhauKgKNH8bkGJEEE8ybX8VYeofrjdxXD3r1vWja5oAHfIy7zOPpjERtkzLB
	 jWDne8rBRovgpxl8FDKY7ADNBr2oUCL/gqNUgdfnZE5rj6fihttSiiw+LROThzg3lE
	 r74KFajpEoJ6H8B1ASURtWqC9U52ZeN5jXPzN5VU=
Date: Tue, 1 Dec 2026 14:41:13 +0100
From: Renzo Davoli <renzo@cs.unibo.it>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
	Davide Berardi <berardi.dav@gmail.com>,
	Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, "Dmitry V . Levin" <ldv@strace.io>,
	Alexey Gladkov <legion@kernel.org>,
	Eugene Syromyatnikov <evgsyr@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	linux-kselftest@vger.kernel.org, strace-devel@lists.strace.io
Subject: Re: [PATCH v11 1/3] seccomp: let the tracer skip a syscall
 independently of its number
Message-ID: <aw7OeaUqwQr_Mfnu@cs.unibo.it>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <avyGylgRmpAHan9r@redhat.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kees,

gentle ping on this one. Oleg has reviewed it, and the only open point is
the new ptrace_skip member in struct seccomp.

If you'd prefer it stored elsewhere, I'll rework the patch.

Thanks,
  renzo

On Tue, Nov 17, 2026 at 05:54:34PM +0100, Oleg Nesterov wrote:
> On 11/14, Renzo Davoli wrote:
> >
> > Add a per-task flag which the tracer sets with
> > seccomp_ptrace_skip_syscall() while the tracee is stopped at the
> > PTRACE_EVENT_SECCOMP stop, after it has set the return value.  When the
> > tracee resumes, seccomp skips the system call like for
> > SECCOMP_RET_ERRNO, which every architecture already handles without
> > touching the return value.
> >
> > The flag is cleared by the tracee before the stop and written by the
> > tracer only while the tracee is stopped, so it needs no locking: the
> > wake-up of the tracee orders it like the registers written by the
> > tracer.
> >
> > The next patch uses this in PTRACE_SET_SYSCALL_INFO.
> >
> > Suggested-by: Michal Suchánek <msuchanek@suse.de>
> > Assisted-by: claude-opus-5-5
> > Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> 
> I am not comfortable to review this change ;) Kees, can you take a look?
> 
> But it LGTM. So FWIW
> 
> Reviewed-by: Oleg Nesterov <oleg@redhat.com>
> 
> 
> 
> (As for the new new member in struct seccomp... we can probably avoid it
>  if you don't like it, but .ptrace_skip looks like the simplest solution
>  for the start)

