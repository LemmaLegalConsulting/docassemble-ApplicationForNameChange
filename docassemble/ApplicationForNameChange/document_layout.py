"""Apply NAM102 layout repairs to individual and bundled AssemblyLine downloads."""
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory

from docassemble.AssemblyLine.al_document import ALDocument
from .pdf_layout import repair_application

__all__ = ['NameChangeApplication', 'OfficialFeeWaiver']


class NameChangeApplication(ALDocument):
    def as_pdf(self, *args, **kwargs):
        result = super().as_pdf(*args, **kwargs)
        if result is None:
            return result
        with TemporaryDirectory() as folder:
            output = Path(folder) / 'application.pdf'
            key = kwargs.get('key', args[0] if args else 'final')
            signers = self.minor_signers
            if key != 'final':
                signers = [signer['name'] if isinstance(signer, dict) else signer for signer in signers]
            repair_application(result.path(), output, signers)
            shutil.copyfile(output, result.path())
        result.commit()
        return result


class OfficialFeeWaiver(ALDocument):
    def as_pdf(self, *args, **kwargs):
        result = super().as_pdf(*args, **kwargs)
        if result is None:
            return result
        with TemporaryDirectory() as folder:
            output = Path(folder) / 'FEE102.pdf'
            repair_application(result.path(), output, form_code='FEE102',
                               form_title='Affidavit to Request Fee Waiver',
                               county=self.county, applicant=self.applicant_name,
                               docket_number=self.docket_number, extra_entries=self.continuations)
            shutil.copyfile(output, result.path())
        result.commit()
        return result
