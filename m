Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC45F606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 13:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBNQj2V+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k149d392zz30VM;
	Sat, 02 Jan 2027 00:17:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798809461;
	cv=none; b=WNDzqEpNXwEhESSn0dToksJ0+SHy1tJudyau2hFOW4hSGcx57zHpjNaGGCNAlsrnMFSOOzvLEKgcHq36kOZm7iPZ/JPdxZRCXs+1laWxGX8npjPQ1BySdIL9/yMWyNQszjZSdMJq6xpqgQyL9/ID+8YWkWK/qcytCcffYL8VU/9zLpmqSjPHEhdN1+vLXSJ+pL0Sa4faSBslFWVIH5bO5b5tQnHa6ZqOoJYGIKXLsu36VfibMluSWwRHfrEPpJIrjJ7qE+k6XYsIGvT+scxZkhcGLdjbLDU+lufndZxwc1Tdanzq+IpkitHIHXwwVluSDOiJ2YUnqr8Rs3SFf/fTqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798809461; c=relaxed/relaxed;
	bh=T8ZiAreUcUlhHKRUU4jaIgXd97BStWttFDzNijosZLY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=SNFTqp+nzkBFn7Wlm3JtvS/ZZIs0b55QHp6+vucRWP/GmRmx+vtr0WcT6PiQNVd0/zO1/qAO+ObgqmJPI++qIX1LXMtJ/DnmLucvb0yM5adzIMKc3obHsUjMU3DRJaVmcGJkBHTBO16vhDAiwyP4BwYnNsiCX27BihwHC9TO4WWGXNBYonUFc3nmsKrnozsl1of2Kgy922GtfsU8xIifdzB2SWRkFbiNC2nqEkLcnoKPTsjNIt/gVV+OJRZ5dzq1jeeKxBTf/YfJU6Er+LWlbG0F9uhspKwlW1lxtM1xbnM2sJU5ejrKnc5NrGSmIGaOUUbnActc+7B8dvNlNJuMwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBNQj2V+; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chenhuacai@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBNQj2V+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chenhuacai@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k149b6bTQz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 02 Jan 2027 00:17:39 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 268264446A
	for <linuxppc-dev@lists.ozlabs.org>; Fri,  1 Jan 2027 13:17:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1A71F000D8
	for <linuxppc-dev@lists.ozlabs.org>; Fri,  1 Jan 2027 13:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798809457;
	bh=T8ZiAreUcUlhHKRUU4jaIgXd97BStWttFDzNijosZLY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HBNQj2V+PEegrJad9eEh2k2k93knkhrj0dI55iiXUIc7EY9WyZVIMeIU+TKLiNmPz
	 daxOakXv8eEIhdvFtOeoDKsBg9H6T+CU22NCC6GnersQwqX7wglFDXijpIv6n181EQ
	 5U9tSxg8FPoEHQUvOlqga5WQ6MYvo/vbqtjAPtjHXZ4v6DE3q17IpX6Hg/+9m08BdZ
	 VAa2sTzk9UoGi8/M/ZDIZm25KhGejHcU2q2qouZhbFIU/953zBSLBuKRNhd+HnjAmi
	 qBU6ZaqByxWVKZyOvpe52WcwxZ83tKCmfvwaccX0YFYx+Bkgg9aUr2KgCF1N4J/asl
	 qWpvdjlC89cdA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f95a796eso1062434066b.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 05:17:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG8Pj7t+VN32GXpz+vLaOyhpJgwwLq9ZAt91FuYamUp8indfgow9nFXIhUn+jw4FeP6Md6c9s0vdUUw1oM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFb5y01ZCEIdb13FdMI9P1ussI7jnY0LcR/HeJJFYFu17+0cyic
	xk2vm2QTfUxZ6qyR9BZybd+6H3mFAnB/nkm6iVtLFw7KPCp4R2i81G1F+9ffuV3i9aZp6vixXSE
	Lttg0vn7RaMLI4gjTHVf77YjGyojXlnc=
X-Received: by 2002:a17:907:948e:b0:c56:8583:6322 with SMTP id
 a640c23a62f3a-c59ea943240mr2040215466b.39.1798809454933; Fri, 01 Jan 2027
 05:17:34 -0800 (PST)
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
References: <20261127100925.3019877-1-ruanjinjie@huawei.com>
 <20261127100925.3019877-5-ruanjinjie@huawei.com> <300fb448-88cb-48c3-b058-41fd7ef48d9e@huawei.com>
In-Reply-To: <300fb448-88cb-48c3-b058-41fd7ef48d9e@huawei.com>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 1 Jan 2027 21:17:23 +0800
X-Gmail-Original-Message-ID: <CAAhV-H5t3cZZeNPdoBtFQLxX1RV1SuWbqtU3bRTki-s2OQQAtg@mail.gmail.com>
X-Gm-Features: Aa3M54r9HMWYpZgINnHnj9Hh1gBdjnP0qT9Sm0PBh9Qpet_u1Mt261tIUySPD6E
Message-ID: <CAAhV-H5t3cZZeNPdoBtFQLxX1RV1SuWbqtU3bRTki-s2OQQAtg@mail.gmail.com>
Subject: Re: [PATCH v9 04/11] LoongArch: kexec_file: Load the other segments
 with common helpers
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, robh@kernel.org, saravanak@kernel.org, 
	akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org, 
	pasha.tatashin@soleen.com, pratyush@kernel.org, ben@cressey.dev, 
	leitao@debian.org, mpilaniy@redhat.com, yeoreum.yun@arm.com, 
	coiby.xu@gmail.com, Yeking@red54.com, prudo@redhat.com, 
	bradley.morgan@linux.dev, sourabhjain@linux.ibm.com, blum@kernel.org, 
	hbathini@linux.ibm.com, qirui.001@bytedance.com, hui.wang@canonical.com, 
	sohammetha01@gmail.com, guoren@kernel.org, gaohan@iscas.ac.cn, 
	ionut.nechita@windriver.com, vishal.l.verma@intel.com, seanjc@google.com, 
	ardb@kernel.org, arnd@arndb.de, tzimmermann@suse.de, kas@kernel.org, 
	rick.p.edgecombe@intel.com, mhklinux@outlook.com, piliu@redhat.com, 
	shradhagupta@linux.microsoft.com, thuth@redhat.com, ebiggers@kernel.org, 
	me@linux.beauty, mclapinski@google.com, graf@amazon.com, 
	tangyouling@kylinos.cn, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Jinjie,

Just some bikesheedings.

On Mon, Dec 14, 2026 at 4:02=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
>
>
> =E5=9C=A8 2026/11/27 18:09, Jinjie Ruan =E5=86=99=E9=81=93:
> > Use the common segment helpers to load the elf core header and the init=
rd
> > instead of open coding them. The initrd and the command line come from
> > the image.
> >
> > Cc: Huacai Chen <chenhuacai@kernel.org>
> > Cc: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Baoquan He <baoquan.he@linux.dev>
> > Cc: Mike Rapoport <rppt@kernel.org>
> > Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> > ---
>
> Hi Huacai, Xuerui,
>
> Do you agree with this rework? As Mike pointed out, your acked-by and
> reviewed-by are very much needed.
>
> Thanks,
> Jinjie
>
>
> >  arch/loongarch/include/asm/kexec.h         |  3 +-
> >  arch/loongarch/kernel/kexec_efi.c          |  3 +-
> >  arch/loongarch/kernel/kexec_elf.c          |  3 +-
> >  arch/loongarch/kernel/machine_kexec_file.c | 71 +++++++---------------
> >  4 files changed, 25 insertions(+), 55 deletions(-)
> >
> > diff --git a/arch/loongarch/include/asm/kexec.h b/arch/loongarch/includ=
e/asm/kexec.h
> > index 6be136e9f0a0..b000e97c95f6 100644
> > --- a/arch/loongarch/include/asm/kexec.h
> > +++ b/arch/loongarch/include/asm/kexec.h
> > @@ -51,8 +51,7 @@ int arch_kimage_file_post_load_cleanup(struct kimage =
*image);
> >  #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_=
cleanup
> >
> >  extern int load_other_segments(struct kimage *image,
> > -             unsigned long kernel_load_addr, unsigned long kernel_size=
,
> > -             char *initrd, unsigned long initrd_len, char *cmdline, un=
signed long cmdline_len);
> > +             unsigned long kernel_load_addr, unsigned long kernel_size=
);
> >  #endif
> >
> >  typedef void (*do_kexec_t)(unsigned long efi_boot,
> > diff --git a/arch/loongarch/kernel/kexec_efi.c b/arch/loongarch/kernel/=
kexec_efi.c
> > index 28a1d0420ba3..4824c47907ac 100644
> > --- a/arch/loongarch/kernel/kexec_efi.c
> > +++ b/arch/loongarch/kernel/kexec_efi.c
> > @@ -77,8 +77,7 @@ static void *efi_kexec_load(struct kimage *image,
> >               /* Try to load additional data */
> >               kernel_segment =3D &image->segment[kernel_segment_number]=
;
> >               ret =3D load_other_segments(image, kernel_segment->mem,
> > -                                       kernel_segment->memsz, initrd,
> > -                                       initrd_len, cmdline, cmdline_le=
n);
> > +                                       kernel_segment->memsz);
This can be put in one line because no 80 chars limit now.

> >               if (!ret)
> >                       break;
> >
> > diff --git a/arch/loongarch/kernel/kexec_elf.c b/arch/loongarch/kernel/=
kexec_elf.c
> > index 1b6b64744c7f..6fda49de330f 100644
> > --- a/arch/loongarch/kernel/kexec_elf.c
> > +++ b/arch/loongarch/kernel/kexec_elf.c
> > @@ -83,8 +83,7 @@ static void *elf_kexec_load(struct kimage *image,
> >
> >       /* Load additional data */
> >       kernel_segment =3D &image->segment[kernel_segment_number];
> > -     ret =3D load_other_segments(image, kernel_segment->mem, kernel_se=
gment->memsz,
> > -                               initrd, initrd_len, cmdline, cmdline_le=
n);
> > +     ret =3D load_other_segments(image, kernel_segment->mem, kernel_se=
gment->memsz);
> >       if (ret < 0)
> >               goto out;
> >
> > diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarc=
h/kernel/machine_kexec_file.c
> > index f16d9ab14726..00940f20b45e 100644
> > --- a/arch/loongarch/kernel/machine_kexec_file.c
> > +++ b/arch/loongarch/kernel/machine_kexec_file.c
> > @@ -115,19 +115,20 @@ static void cmdline_add_elfcorehdr(struct kimage =
*image, unsigned long *cmdline_
> >   * locations, this function will undo changes to the image and return =
non zero.
> >   */
> >  int load_other_segments(struct kimage *image,
> > -                     unsigned long kernel_load_addr, unsigned long ker=
nel_size,
> > -                     char *initrd, unsigned long initrd_len, char *cmd=
line, unsigned long cmdline_len)
> > +                     unsigned long kernel_load_addr, unsigned long ker=
nel_size)
> >  {
> > -     int ret =3D 0;
> > +     struct kexec_buf kbuf =3D {
> > +             .image =3D image,
> > +             /* Don't allocate anything below the kernel */
> > +             .buf_min =3D kernel_load_addr + kernel_size,
> > +             .buf_max =3D ULONG_MAX,
> > +     };
> >       unsigned long cmdline_tmplen =3D 0;
> >       unsigned long initrd_load_addr =3D 0;
> >       unsigned long orig_segments =3D image->nr_segments;
> > +     char *cmdline =3D image->cmdline_buf;
> >       char *modified_cmdline =3D NULL;
> > -     struct kexec_buf kbuf =3D {};
> > -
> > -     kbuf.image =3D image;
> > -     /* Don't allocate anything below the kernel */
> > -     kbuf.buf_min =3D kernel_load_addr + kernel_size;
> > +     int ret =3D 0;
Just my own preference, I want to declare variables from simple to
complex, so I want to keep ret at the beginning and kbuf at the end.

I know there is a "reverse fir tree" style, but I don't like it ...

> >
> >       modified_cmdline =3D kzalloc(COMMAND_LINE_SIZE, GFP_KERNEL);
> >       if (!modified_cmdline)
> > @@ -140,79 +141,51 @@ int load_other_segments(struct kimage *image,
> >  #ifdef CONFIG_CRASH_DUMP
> >       /* Load elf core header */
> >       if (image->type =3D=3D KEXEC_TYPE_CRASH) {
> > -             void *headers;
> > -             unsigned long headers_sz;
> > -
> > -             ret =3D crash_prepare_headers(true, &headers, &headers_sz=
, NULL);
> > -             if (ret < 0) {
> > -                     pr_err("Preparing elf core header failed\n");
> > +             ret =3D kexec_prepare_elf_core_header(image, true, NULL);
> > +             if (ret)
> >                       goto out_err;
> > -             }
> >
> > -             kbuf.buffer =3D headers;
> > -             kbuf.bufsz =3D headers_sz;
> > -             kbuf.mem =3D KEXEC_BUF_MEM_UNKNOWN;
> > -             kbuf.memsz =3D headers_sz;
> >               kbuf.buf_align =3D SZ_64K; /* largest supported page size=
 */
> > -             kbuf.buf_max =3D ULONG_MAX;
> >               kbuf.top_down =3D true;
> > +             kbuf.memsz =3D image->elf_headers_sz;
> >
> > -             ret =3D kexec_add_buffer(&kbuf);
> > -             if (ret < 0) {
> > -                     vfree(headers);
> > +             ret =3D kexec_add_elf_core_header(image, &kbuf);
> > +             if (ret)
> >                       goto out_err;
> > -             }
> > -
> > -             if (unlikely(image->elf_headers))
> > -                     vfree(image->elf_headers);
> > -
> > -             image->elf_headers =3D headers;
> > -             image->elf_load_addr =3D kbuf.mem;
> > -             image->elf_headers_sz =3D headers_sz;
> > -
> > -             kexec_dprintk("Loaded elf core header at 0x%lx bufsz=3D0x=
%lx memsz=3D0x%lx\n",
> > -                           image->elf_load_addr, kbuf.bufsz, kbuf.mems=
z);
> >
> >               /* Add the mem=3Dsize@start parameter to the command line=
 */
> >               cmdline_add_mem(&cmdline_tmplen, modified_cmdline);
> >
> >               /* Add the elfcorehdr=3Dsize@start parameter to the comma=
nd line */
> > -             cmdline_add_elfcorehdr(image, &cmdline_tmplen, modified_c=
mdline, headers_sz);
> > +             cmdline_add_elfcorehdr(image, &cmdline_tmplen, modified_c=
mdline,
> > +                                    image->elf_headers_sz);
The same, this can be put in one line.


Huacai

> >       }
> >  #endif
> >
> >       /* Load initrd */
> > -     if (initrd) {
> > -             kbuf.buffer =3D initrd;
> > -             kbuf.bufsz =3D initrd_len;
> > -             kbuf.mem =3D KEXEC_BUF_MEM_UNKNOWN;
> > -             kbuf.memsz =3D initrd_len;
> > +     if (image->initrd_buf) {
> >               kbuf.buf_align =3D 0;
> >               /* within 1GB-aligned window of up to 32GB in size */
> >               kbuf.buf_max =3D round_down(kernel_load_addr, SZ_1G) + (u=
nsigned long)SZ_1G * 32;
> >               kbuf.top_down =3D false;
> >
> > -             ret =3D kexec_add_buffer(&kbuf);
> > -             if (ret < 0)
> > +             ret =3D kexec_add_initrd(image, &kbuf);
> > +             if (ret)
> >                       goto out_err;
> >               initrd_load_addr =3D kbuf.mem;
> >
> > -             kexec_dprintk("Loaded initrd at 0x%lx bufsz=3D0x%lx memsz=
=3D0x%lx\n",
> > -                           initrd_load_addr, kbuf.bufsz, kbuf.memsz);
> > -
> >               /* Add the initrd=3Dstart,size parameter to the command l=
ine */
> >               cmdline_add_initrd(image, &cmdline_tmplen, modified_cmdli=
ne, initrd_load_addr);
> >       }
> >
> > -     if (cmdline_len + cmdline_tmplen > COMMAND_LINE_SIZE) {
> > +     if (image->cmdline_buf_len + cmdline_tmplen > COMMAND_LINE_SIZE) =
{
> >               pr_err("Appending command line exceeds COMMAND_LINE_SIZE\=
n");
> >               ret =3D -EINVAL;
> >               goto out_err;
> >       }
> >
> > -     memcpy(modified_cmdline + cmdline_tmplen, cmdline, cmdline_len);
> > -     cmdline =3D modified_cmdline;
> > -     image->arch.cmdline_ptr =3D (unsigned long)cmdline;
> > +     memcpy(modified_cmdline + cmdline_tmplen, cmdline, image->cmdline=
_buf_len);
> > +     image->arch.cmdline_ptr =3D (unsigned long)modified_cmdline;
> >
> >       return 0;
> >
>

