Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5834B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WTXr3uPe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfjvH4ZMfz3bSy;
	Thu, 03 Dec 2026 03:31:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::636" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796229099;
	cv=pass; b=jUf/H8LISgHUZ/JyXHFfVsovcbQlITbvg18yhlO/vvZTbQRUrBPXaqa3GU5iNQbhYzH4Eh4XsDVSZlDLyyIgZTcA8zgxT8gOsRbthOkrlsTLMLAkKrG9grCls9dehqLVNR2M9vEpK2B7NULrrzBWnUgDECITLGtZPK4ZDIy8hBlKEvzX4wSI10nZSIsjtlz0B903eIwI9zisQL5Ri0Bjl5VbI2v1f7D/UrfqlFJ/wU6VeU2ktzEtiNihj/UCYVyH5Sv+bnhy5K8EvOE2Fmn03o+lQEgbG4OwSgyE/NdWQY6PXiSGPAVMNUs/qZWMSIagj/tVrzK8yYb7rwIbByFlgw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796229099; c=relaxed/relaxed;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Bdd0AA8ZJTZ91CiMIXle/KU/LESeuf5DC0nD/2MuqeiNdslrslcV5RMzmgjbf+cd021zXwLbPn6VrgxU8DIvIL2fVzg0zkF3K55RAQdmIe5d4tewypu3fJrVoY6O1BVROa8mNY7n+CjWhVMjQogHYbIHlTF7OoWuU0u48/itNtSwsaS0hDJS07X3Q6JJnkkztApuZD5OOs65+I6sgw94miXGK/Kyd+XagK9jrqYsMuc73GVzIJvH7eF3QCkT/Ug+TYi1d6VMzZ6g1V6EHTO2fSN6sa0dnlO+RS8qaNZ1KYkmIz3+k0buTyqw0J2O+0rjFYdKwgzdssYS3syTcL3r0w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WTXr3uPe; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WTXr3uPe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com [IPv6:2a00:1450:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfjvG1Ts2z3bSK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:31:37 +1100 (AEDT)
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5126505cb3so1804305166b.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=spRZnbZROufcVJgP0qDjXxdGXepU/BW5/rU+Kbe7nT0OrjSkIYcOzBlKz+dPZqJq5L
         TuN0VsJv8T8CrytQ+GMaiEXZZ6VLPrWEHbNfrMaQnKz0PM+dJ/315tcvlWOs7IB+DyJJ
         0w0BhDOhrHcQv4w7eh74DLdAH2pXCQtYqzKovjEBCZmdgy4qiUY9AuNg5Lo9Ab80vRjY
         XkTHV0LVqMa7IQNh2SPFp3NPSEbxUjjW8fNitMFgO8ighet2CfiakHA3RFFa7QH36/Iy
         QlUNicrdWQqpikWISgti8BGQH75SUMxSiKZHXhEc9OpE2sOWKYi3GBwUc+r0npLKm5Zn
         ZMUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=J8QpQXpDNjemiPPLJHTYs0g9cqqme7qh2mrZzVBpVT0=;
        b=pMiWiBh/+eNmQ+XWhYa68lwwvSxQOJsD2X9A3BfcK2RjXZwtUvZ3R6gAGl3cj77R6r
         LStpvrb7AaPdOQG5uHjwwLBvyIZqIacbcCz4UVvIRDOhJKAm+BSue9tSJgV5qkEIqXDR
         ncCD23HYJ9eObE0gcBWs6dgDl7u3ZC/EWnY9NbGP/miUULmSLVUc94oaWtgJ1DiYdXtT
         PoB9fmEHNWQo6rVkN8/d4xBM49oVmyPHsLmYIgjbVDfDn1hz7+WbKB9pC5xeKBSf8RCx
         onjq+Q7or/rPfx15yovEHZILqAvUTstdYTeAE2n8FusWNVlPlkfcLq9n46izZm6D6Y88
         CMfg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=WTXr3uPebtv1Es+yYQn2nnj96GZPOvp18rNNVV1ozpGLsH0yY2knppnFSEMCKXqFsw
         6mmNVm9dPN/GTwDqYlLxqDXlCD+vzgWqStXRXChVoDgvh8WcQrVfrdbzLMkTv0F26hPV
         OMFEkvT6kVItPr4iJcUi1msun5RTWukzO6Mc2fNBS/ZuWXsadDdpk91O3WDNscv0fUKn
         ki4Mc/VyNhIWCu1ZqKOdI6aTiHJEpMN2Ip9eK1FK1qMEDXnswFD9ug8f1wk+ThRSwtoW
         ZGh3NWSQHGipIe/wvCtEiz3KNE4m52tjZOVq/zqJbVbmNWcZ8bM2MEh+9HMLClNUJ7T0
         iXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=In66imck2gWL811aNzb3SLHNtX4n0upmybnkQiHd+fBnlM74y/zwxWPRa57K8oPIXB
         1nPNNE85TNc/zm6T3diACKKW+AIoC/ABNEK7KLHQKZ9FFnDqNLLI93cKbc3lwK2xP4EL
         q/cMRdBf6oD5Aao65WP7+L9Q/5JOD7yQcy5PnBjMpt9SormbRofLFR6lJdukDIlJ4qp+
         olKdADuoOei6z6dUVsiEIeHCHwnEG6lcIetL/JuDBzp706uJMqEFE4zhoMsTe561qKEZ
         VjFAcplxXl1LeTtFt2zJnagmbxP2jh/PPJE5fQMf5syhGhKjhXOn4nuBG+3eNBXRsO8F
         3RcA==
X-Forwarded-Encrypted: i=1; AL+hErHpnfSgdcpqYRm3z6Z2RFNNVSbU52Y+L3YMRbaYmJlPdR641J0vKL8XBSAaSTy3dyJoP7hY7h9vNXFLesQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8pPOVZrncpVVvDXsaUeqFBc3RUfhRswe7OBpJauu0CI20sfj81
	8i/ycZ18WtSFLA4TStP5GYB1aQo9vn+uIiJViGBby5tPgJgboEL3CVN8tVFBt8ZXCQF/pUpoAH2
	meG72s8lrcwEj/oLzQVRxugVLEqy9uOEYqzee9i2R
X-Gm-Gg: AZFdTZfOCCotqyKDVCMkE4tqmy9KGi4xvSZR8SkuuGy8byaTKKQTEFZRBRkls3Tn1qe
	/d6KOY03CVMYOHRz9DgtZdF3ujxEXGQv5JT6tcFXkaItEP95GAsDAopQwrBpIO0cqsaOSZYW6S0
	drql//bnC+WgqolY6Q8F0l7clsmPlw6RsuRRl/eEzlkQvrFTMJDzoyOe2YvMBDZKHFIhH+/9Glr
	WMdcQFxBSrpVd4a3hFkkMe6DepHu22Z+Mpni7C4fDddUFf+fxJxF5xh/OJ0Uae6XfXx4gmF/4NF
	CNRM/mBt+2CQjVPCNhRwJxDAGoHdinn5npGVPz1YIF0MfBFmK6+xPWb+SaP+1JRRPpchXjSedVo
	pt+xQ+OGkBbtPRBr8EtjvBJhjVt0HaqcOV36IZIjtT6DMkuvUG6t/Z/OsSPw2kunZg3e8PakpfP
	/23Etxe+oVNkr93fS1nzZo6RzZrqhf8CXxc4kj1pTD9rxR9b3RtDVI/txVYLEOa5yds+uaJBi4j
	bZQpvaCgXxdl4sj6V5k3ZMmmNfmLg==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/

